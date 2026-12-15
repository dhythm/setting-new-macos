#!/usr/bin/env bash
# ステージされた PNG を可逆 WebP に変換し、リポジトリ内の参照を書き換える。
# pre-commit フック（.husky/pre-commit）から呼ばれる。手動実行も可。
# 必要なもの: cwebp（brew install webp）
set -euo pipefail

root=$(git rev-parse --show-toplevel)
cd "$root"

pngs=()
while IFS= read -r -d '' f; do
  pngs+=("$f")
done < <(git diff --cached --name-only --diff-filter=ACMR -z -- '*.png' '*.PNG')

[ "${#pngs[@]}" -eq 0 ] && exit 0

if ! command -v cwebp >/dev/null 2>&1; then
  echo "png-to-webp: cwebp が見つかりません。'brew install webp' でインストールしてください。" >&2
  echo "png-to-webp: (一時的に回避するなら git commit --no-verify)" >&2
  exit 1
fi

tmp=$(mktemp -d)
trap 'command rm -rf "$tmp"' EXIT

names=()
for png in "${pngs[@]}"; do
  webp="${png%.*}.webp"
  # 作業ツリーではなくステージされた内容を変換する
  git show ":$png" >"$tmp/src.png"
  cwebp -quiet -lossless -z 9 -exact -metadata icc "$tmp/src.png" -o "$webp"
  git rm --cached --quiet -- "$png"
  command rm -f -- "$png"
  git add -- "$webp"
  names+=("$(basename "$png")")
  echo "png-to-webp: $png -> $webp"
done

# 参照の書き換え（インデックスと作業ツリーを別々に書き換え、未ステージの変更を巻き込まない）
export PNG_NAMES
PNG_NAMES=$(printf '%s\n' "${names[@]}")
rewrite='
  BEGIN { @n = grep { length } split /\n/, $ENV{PNG_NAMES} }
  for my $name (@n) {
    (my $stem = $name) =~ s/\.png\z//i;
    s{(?<![A-Za-z0-9_.\-])\Q$name\E}{$stem.webp}g;
  }
'

files=()
for name in "${names[@]}"; do
  while IFS= read -r -d '' f; do
    files+=("$f")
  done < <(git grep --cached -I -l -z -F -e "$name" || true)
done
[ "${#files[@]}" -eq 0 ] && exit 0

printf '%s\0' "${files[@]}" | sort -zu | while IFS= read -r -d '' f; do
  mode=$(git ls-files -s -- "$f" | awk '{print $1; exit}')
  blob=$(git show ":$f" | perl -pe "$rewrite" | git hash-object -w --stdin)
  git update-index --cacheinfo "$mode,$blob,$f"
  [ -f "$f" ] && perl -pi -e "$rewrite" "$f"
  echo "png-to-webp: 参照を更新 $f"
done

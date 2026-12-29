#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
root=docs/engineering-principles
status=0
fail() { echo "$1" >&2; status=1; }

while IFS= read -r file; do
  dir=$(dirname "$file")
  while IFS= read -r link; do
    [[ -e "$dir/$link" ]] || fail "$file: broken link $link"
  done < <(grep -oP '\]\(\K(?!https?:)[^)#]+' "$file" || true)

  name=$(basename "$file")
  index="$dir/index.md"
  target="($name)"
  if [[ $name == index.md ]]; then
    index="$root/index.md"
    target="($(basename "$dir")/index.md)"
  fi
  [[ $file == "$root/index.md" || $file == README.md ]] || grep -qF "$target" "$index" || fail "$file: missing from $index"
done < <(echo README.md; find "$root" -name '*.md')

ids=$(grep -rhoP '^## \K[A-Z]{3}-\d+(?=\.)' "$root")
repeated=$(sort <<<"$ids" | uniq -d)
[[ -z $repeated ]] || fail "repeated ids: $repeated"

while IFS=: read -r file id; do
  grep -qxF "$id" <<<"$ids" || fail "$file: unknown rule $id"
done < <(grep -roP '\b(ARC|CTX|API|ENG|MON|NAM|DOM|APP|UOW|PRO|SCH|MIG|TYP|STY|LAN|CFG|TST|HOW|FRO|STA|DES|INT|AGT|DEP|GAT|CIC|SOL|DOC)-\d+' "$root" README.md)

[[ $status == 0 ]] && echo "ok: $(wc -l <<<"$ids") rules"
exit $status

#!/usr/bin/env bash
# Checks the App Store Connect field limits of every locale in appstore/metadata/.
#   name 2–30 chars · subtitle ≤30 · promotional text ≤170 · description ≤4000 · release notes ≤4000
#   keywords ≤100 bytes, comma-separated, no spaces after commas, each keyword > 2 chars, not the app name
#   URLs start with https://
# Characters are counted as Unicode code points (what App Store Connect counts); keywords in UTF-8 bytes.
# Usage: appstore/check-limits.sh          exit status 1 if any field is out of bounds
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/metadata"
fail=0

chars() { python3 -c 'import sys; print(len(sys.stdin.read().rstrip("\n")))' < "$1"; }
bytes() { python3 -c 'import sys; print(len(sys.stdin.buffer.read().rstrip(b"\n")))' < "$1"; }
check() { # check <file> <min> <max> <count>
  local f="$1" min="$2" max="$3" n="$4" status="ok"
  if [ ! -s "$f" ]; then status="MISSING"; fail=1
  elif [ "$n" -lt "$min" ] || [ "$n" -gt "$max" ]; then status="OUT OF BOUNDS"; fail=1; fi
  printf '  %-22s %5s / %-5s %s\n' "$(basename "$f")" "$n" "$max" "$status"
}

for locale in "$DIR"/*/; do
  locale="${locale%/}"
  echo "$(basename "$locale")"
  check "$locale/name.txt" 2 30 "$(chars "$locale/name.txt")"
  check "$locale/subtitle.txt" 0 30 "$(chars "$locale/subtitle.txt")"
  check "$locale/promotional_text.txt" 0 170 "$(chars "$locale/promotional_text.txt")"
  check "$locale/description.txt" 1 4000 "$(chars "$locale/description.txt")"
  check "$locale/release_notes.txt" 0 4000 "$(chars "$locale/release_notes.txt")"
  check "$locale/keywords.txt" 1 100 "$(bytes "$locale/keywords.txt")"
  kw="$(tr -d '\n' < "$locale/keywords.txt")"
  name="$(tr -d '\n' < "$locale/name.txt" | tr '[:upper:]' '[:lower:]')"
  if [[ "$kw" == *", "* || "$kw" == *" ,"* ]]; then echo "  keywords: space next to a comma"; fail=1; fi
  IFS=',' read -ra words <<< "$kw"
  for w in "${words[@]}"; do
    if [ "$(printf '%s' "$w" | python3 -c 'import sys; print(len(sys.stdin.read()))')" -le 2 ]; then echo "  keywords: '$w' is 2 characters or less"; fail=1; fi
    if [ "$(printf '%s' "$w" | tr '[:upper:]' '[:lower:]')" = "$name" ]; then echo "  keywords: '$w' repeats the app name"; fail=1; fi
  done
  dupes="$(printf '%s\n' "${words[@]}" | sort | uniq -d)"
  [ -n "$dupes" ] && { echo "  keywords: repeated: $dupes"; fail=1; }
  for u in support_url marketing_url privacy_url; do
    url="$(tr -d '\n' < "$locale/$u.txt")"
    if [[ "$url" != https://* ]]; then echo "  $u.txt: not an https URL"; fail=1; else printf '  %-22s ok\n' "$u.txt"; fi
  done
done
[ "$fail" -eq 0 ] && echo "All fields within App Store Connect limits." || echo "Some fields are out of bounds."
exit "$fail"

#!/usr/bin/env bash
# Print the Advent of Code puzzle text for YEAR DAY, fetching it at most once.
#
#   fetch-puzzle.sh YEAR DAY            # cached copy, fetch only if missing
#   fetch-puzzle.sh YEAR DAY --refresh  # re-fetch, only if the cache lacks Part Two
#
# Cache: priv/puzzle/YEAR/day-DD.html (gitignored: puzzle text is not ours to redistribute).
# Requests carry an honest User-Agent and the session cookie from ~/.adventofcode.session
# (the same file the `aoc` mix tasks use), so Part Two is included once Part One is solved.
set -euo pipefail

year="${1:?usage: fetch-puzzle.sh YEAR DAY [--refresh]}"
day="$((10#${2:?usage: fetch-puzzle.sh YEAR DAY [--refresh]}))"
refresh="${3:-}"

root="$(git rev-parse --show-toplevel)"
cache="$root/priv/puzzle/$year/day-$(printf %02d "$day").html"
user_agent="aoc_elixir-review-skill/1.0 (personal study tool; curl)"
cookie_file="$HOME/.adventofcode.session"

has_part_two() { grep -q -- '--- Part Two ---' "$cache"; }

if [[ -f "$cache" ]]; then
  if [[ "$refresh" != "--refresh" ]] || has_part_two; then
    cat "$cache"
    exit 0
  fi
fi

url="https://adventofcode.com/$year/day/$day"
echo "Fetching $url" >&2

if [[ -f "$cookie_file" ]]; then
  # Cookie goes through stdin so it never shows up in the process list.
  page="$(printf 'Cookie: session=%s' "$(tr -d '[:space:]' < "$cookie_file")" |
    curl --fail --silent --show-error --user-agent "$user_agent" -H @- "$url")"
else
  echo "No $cookie_file: fetching anonymously, Part Two will be missing." >&2
  page="$(curl --fail --silent --show-error --user-agent "$user_agent" "$url")"
fi

articles="$(printf '%s' "$page" | perl -0ne 'print "$1\n\n" while /<article class="day-desc">(.*?)<\/article>/sg')"
if [[ -z "$articles" ]]; then
  echo "No puzzle text found on $url (not unlocked yet?)." >&2
  exit 1
fi

mkdir -p "$(dirname "$cache")"
printf '<!-- %s fetched %s -->\n%s' "$url" "$(date -u +%FT%TZ)" "$articles" > "$cache"
cat "$cache"

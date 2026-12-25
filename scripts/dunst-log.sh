#!/usr/bin/env bash
MAX=100
export LC_ALL=C.UTF-8
mono=$(python3 -c 'import time; print(int(time.monotonic()*1e6))')
hist=$(dunstctl history)

list=$(jq -r --argjson mono "$mono" '
  def flat: gsub("[\r\n]+";" ");
  .data[0][] | "\((now - ($mono - .timestamp.data)/1e6) | localtime | strftime("%a %H:%M"))  \(.summary.data | flat) - \(.body.data | flat)"' <<<"$hist" | sed -E "s/^(.{$MAX}).+/\1…/")

sel=$(wofi --dmenu 2>/dev/null <<<"$list")
[ -z "$sel" ] && exit
n=$(grep -nxF -m1 -- "$sel" <<<"$list" | cut -d: -f1)

tmp=$(mktemp --suffix=.txt)
jq -r --argjson n "$n" '.data[0][$n-1] | "\(.appname.data): \(.summary.data)\n\n\(.body.data)"' <<<"$hist" > "$tmp"
kitty nvim -c 'set wrap linebreak' "$tmp"
rm -f "$tmp"

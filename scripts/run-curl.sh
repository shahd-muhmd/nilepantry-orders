#!/usr/bin/env bash
# Run from the repository root (Git Bash on Windows): bash scripts/run-curl.sh
H=jsonplaceholder.typicode.com; B=https://$H; D=network/curl
run() { f=$1; shift; { echo "\$ $(printf '%q ' "$@")"; "$@" 2>&1; echo; } > "$D/$f"; echo "saved $f"; }
{ echo "\$ nslookup -type=A $H"; nslookup -type=A $H 2>&1; echo "\$ nslookup -type=AAAA $H"; nslookup -type=AAAA $H 2>&1; } > $D/01-dns-lookup.txt
run 02-timing.txt curl -sS -o /dev/null -w 'time_namelookup: %{time_namelookup}\ntime_connect: %{time_connect}\ntime_appconnect: %{time_appconnect}\ntime_total: %{time_total}\n' $B/users/1
run 03-get-customer.txt curl -sS -v $B/users/1
run 04-head.txt curl -sS -I $B/users/1
run 05-post-task.txt curl -sS -i -X POST $B/todos -H 'Content-Type: application/json' -d '{"title":"Deliver NP-MAA-29874","completed":false,"userId":1}'
run 06-not-found.txt curl -sS -i $B/todos/9999
run 07-plain-http.txt curl -sS -i http://example.com

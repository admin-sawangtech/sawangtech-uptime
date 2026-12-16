#!/usr/bin/env bash
# Checks each public site in sites.txt. A site is "up" on HTTP 2xx or 3xx within 20 seconds (3 tries).
# Status only: no sign-in, no customer data.
set -u
down=0
echo "| Site | Status | HTTP | Time (s) |" > report.md
echo "|---|---|---|---|" >> report.md
while read -r name url; do
  [ -z "$name" ] && continue
  code=000; t=0
  for try in 1 2 3; do
    out=$(curl -s -o /dev/null -w '%{http_code} %{time_total}' -m 20 -A "sawangtech-uptime" "$url" || true)
    code=${out%% *}; t=${out##* }
    [[ "$code" =~ ^[23] ]] && break
    sleep 10
  done
  if [[ "$code" =~ ^[23] ]]; then s="UP"; else s="DOWN"; down=$((down+1)); fi
  echo "| $name | $s | $code | $t |" >> report.md
done < sites.txt
cat report.md
exit $down

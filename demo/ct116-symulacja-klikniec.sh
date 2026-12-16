#!/bin/bash
# Simulate 3 opens and 2 clicks in the demo campaign.
IDS=$(curl -s "http://127.0.0.1:8025/api/v1/messages?limit=20" | jq -r '.messages[].ID')
n=0
for id in $IDS; do
  n=$((n+1))
  BODY=$(curl -s "http://127.0.0.1:8025/api/v1/message/$id" | jq -r .HTML)
  LINK=$(echo "$BODY" | grep -oE 'http://192\.168\.100\.64/?\?rid=[A-Za-z0-9]+' | head -1)
  TRK=$(echo "$BODY" | grep -oE 'http://192\.168\.100\.64/track\?rid=[A-Za-z0-9]+' | head -1)
  if [ "$n" -le 3 ]; then curl -s -o /dev/null "$TRK"; fi
  if [ "$n" -le 2 ]; then curl -s -o /dev/null -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" "$LINK"; fi
  if [ "$n" -eq 1 ]; then echo "przyklad linku: $LINK"; fi
done
KEY=$(sqlite3 /opt/gophish/gophish.db "select api_key from users where id=1")
curl -sk -H "Authorization: Bearer $KEY" https://127.0.0.1:3333/api/campaigns/1/summary | jq -c .stats

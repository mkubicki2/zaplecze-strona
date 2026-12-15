#!/bin/sh
# Wdraża site/index.html do CT114 na moxik2 przez VM Hermesa.
# Uruchom z katalogu repozytorium na komputerze z dostępem SSH do Hermesa:
#   sh deploy/deploy.sh
set -eu

HERMES=root@192.168.100.29
MOXIK2=root@192.168.100.55
CT=114
URL=https://zaplecze.koteuaki.cc/

scp -q site/index.html "$HERMES:/tmp/zaplecze_index.html"
ssh "$HERMES" "scp -q -i ~/.ssh/id_ed25519_hermes /tmp/zaplecze_index.html $MOXIK2:/root/zaplecze_index.html && \
  ssh -i ~/.ssh/id_ed25519_hermes $MOXIK2 'pct exec $CT -- cp -p /var/www/zaplecze/index.html /var/www/zaplecze/.index.html.prev && \
  pct push $CT /root/zaplecze_index.html /var/www/zaplecze/index.html --perms 644'"

sleep 2
curl -s -o /dev/null -w "Strona publiczna: HTTP %{http_code}\n" "$URL?t=$(date +%s)"

#!/bin/sh
# Wdraża katalog site/ (index.html + img/) do CT114 na moxik2 przez VM Hermesa.
# Uruchom z katalogu repozytorium na komputerze z dostępem SSH do Hermesa:
#   sh deploy/deploy.sh
set -eu

HERMES=root@192.168.100.29
MOXIK2=root@192.168.100.55
CT=114
URL=https://zaplecze.koteuaki.cc/

tar -czf - -C site . | ssh "$HERMES" "cat > /tmp/zaplecze_site.tar.gz && \
  scp -q -i ~/.ssh/id_ed25519_hermes /tmp/zaplecze_site.tar.gz $MOXIK2:/root/zaplecze_site.tar.gz && \
  ssh -i ~/.ssh/id_ed25519_hermes $MOXIK2 'pct exec $CT -- cp -p /var/www/zaplecze/index.html /var/www/zaplecze/.index.html.prev && \
  pct push $CT /root/zaplecze_site.tar.gz /tmp/zaplecze_site.tar.gz --perms 644 && \
  pct exec $CT -- tar -xzf /tmp/zaplecze_site.tar.gz -C /var/www/zaplecze && \
  pct exec $CT -- rm -f /tmp/zaplecze_site.tar.gz'"

sleep 2
curl -s -o /dev/null -w "Strona publiczna: HTTP %{http_code}\n" "$URL?t=$(date +%s)"

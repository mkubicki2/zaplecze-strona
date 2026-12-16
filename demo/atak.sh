#!/bin/bash
# Demo "atak" na komputer biura (CT116, 192.168.100.64) - uruchamiane z Hermesa.
# 1) zgadywanie hasła po SSH (alert: brute force), 2) masowa zmiana plików faktur (alert: FIM).
# Użycie z laptopa:  ssh root@192.168.100.29 /root/zaplecze-demo/atak.sh
TARGET=192.168.100.64
K=~/.ssh/id_ed25519_hermes
echo "[1/2] Zgadywanie hasła: 12 prób logowania na nieistniejące konta..."
for u in admin administrator biuro ksiegowa test user root1 kasia marek szef recepcja backup; do
  ssh -o BatchMode=yes -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
      -o PreferredAuthentications=password -o ConnectTimeout=3 "$u@$TARGET" true 2>/dev/null
done
echo "[2/2] Udawany ransomware: zmiana nazw faktur na *.zaszyfrowane..."
ssh -i $K root@192.168.100.55 'pct exec 116 -- bash -c "cd /srv/faktury && for f in *.pdf; do mv \"\$f\" \"\$f.zaszyfrowane\"; done; echo Zaplacic 2 BTC > CZYTAJ_MNIE.txt"'
echo "Gotowe. Alerty w panelu Wazuh: https://192.168.100.66 -> Threat Hunting (agent biuro-komputer-1)."
echo "Przywrócenie plików: /root/zaplecze-demo/reset.sh"

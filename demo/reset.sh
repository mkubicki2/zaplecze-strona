#!/bin/bash
# Przywraca folder faktur na CT116 do stanu sprzed demo.
ssh -i ~/.ssh/id_ed25519_hermes root@192.168.100.55 'pct exec 116 -- bash -c "cd /srv/faktury && rm -f CZYTAJ_MNIE.txt && for f in *.zaszyfrowane; do [ -e \"\$f\" ] && mv \"\$f\" \"\${f%.zaszyfrowane}\"; done; ls | wc -l"' | sed 's/^/Plików faktur: /'

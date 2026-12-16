#!/bin/bash
# Runs inside CT116: installs the Wazuh agent as "biuro-komputer-1", watches /srv/faktury in real time.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get install -y -qq gnupg openssh-server rsyslog >/dev/null
systemctl enable --now ssh rsyslog >/dev/null 2>&1 || true
sleep 2; logger -p auth.info "rsyslog auth.log init"; test -f /var/log/auth.log
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg --yes
echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list
apt-get update -qq
WAZUH_MANAGER=192.168.100.66 WAZUH_AGENT_NAME=biuro-komputer-1 apt-get install -y -qq wazuh-agent >/dev/null

# demo folder with "invoices", watched in real time
mkdir -p /srv/faktury
for i in $(seq -w 1 12); do echo "Faktura FV/2026/11/$i - demo" > /srv/faktury/FV_2026_11_$i.pdf; done
sed -i 's#</syscheck>#  <directories realtime="yes" report_changes="no">/srv/faktury</directories>\n  </syscheck>#' /var/ossec/etc/ossec.conf
grep -q "/var/log/auth.log" /var/ossec/etc/ossec.conf || sed -i 's#</ossec_config>\s*$#  <localfile><log_format>syslog</log_format><location>/var/log/auth.log</location></localfile>\n</ossec_config>#' /var/ossec/etc/ossec.conf
systemctl daemon-reload
systemctl enable --now wazuh-agent
sleep 15
grep -E "Connected to the server|ERROR" /var/ossec/logs/ossec.log | tail -3

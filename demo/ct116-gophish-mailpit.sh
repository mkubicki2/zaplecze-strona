#!/bin/bash
# Runs inside CT116 (demo-phish). GoPhish + Mailpit for the phishing demo, LAN only.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl unzip sqlite3 jq ca-certificates >/dev/null

# Mailpit: fake inbox that catches every mail GoPhish sends (nothing leaves the box)
MP_VER=$(curl -s https://api.github.com/repos/axllent/mailpit/releases/latest | jq -r .tag_name)
curl -sL "https://github.com/axllent/mailpit/releases/download/${MP_VER}/mailpit-linux-amd64.tar.gz" | tar xz -C /usr/local/bin mailpit
cat >/etc/systemd/system/mailpit.service <<'EOF'
[Unit]
Description=Mailpit (demo inbox)
After=network.target
[Service]
ExecStart=/usr/local/bin/mailpit --listen 0.0.0.0:8025 --smtp 127.0.0.1:1025 --max 500
Restart=always
[Install]
WantedBy=multi-user.target
EOF

# GoPhish
GP_VER=v0.12.1
mkdir -p /opt/gophish && cd /opt/gophish
curl -sL -o gp.zip "https://github.com/gophish/gophish/releases/download/${GP_VER}/gophish-${GP_VER}-linux-64bit.zip"
unzip -oq gp.zip && rm gp.zip && chmod +x gophish
jq '.admin_server.listen_url="0.0.0.0:3333" | .phish_server.listen_url="0.0.0.0:80"' config.json > c.tmp && mv c.tmp config.json
cat >/etc/systemd/system/gophish.service <<'EOF'
[Unit]
Description=GoPhish (demo)
After=network.target
[Service]
WorkingDirectory=/opt/gophish
ExecStart=/opt/gophish/gophish
StandardOutput=append:/var/log/gophish.log
StandardError=append:/var/log/gophish.log
Restart=always
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now mailpit gophish
sleep 8
grep -o 'password [^ "]*' /var/log/gophish.log | head -1 | awk '{print $2}' > /root/gophish-initial-password.txt
chmod 600 /root/gophish-initial-password.txt
echo "mailpit: $(systemctl is-active mailpit), gophish: $(systemctl is-active gophish)"

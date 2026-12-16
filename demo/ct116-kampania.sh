#!/bin/bash
# Runs inside CT116. Creates the demo phishing campaign via the GoPhish API and simulates a few clicks.
set -euo pipefail
KEY=$(sqlite3 /opt/gophish/gophish.db "select api_key from users where id=1")
API="https://127.0.0.1:3333/api"
gp() { curl -sk -H "Authorization: Bearer $KEY" -H "Content-Type: application/json" "$@"; }

gp -X POST "$API/smtp/" -d '{"name":"Demo: skrzynka Mailpit","host":"127.0.0.1:1025","from_address":"Kurier24 Dostawy <powiadomienia@kurier24-dostawy.demo>","ignore_cert_errors":true,"interface_type":"SMTP"}' >/dev/null

TPL_HTML=$(cat <<'EOF'
<html><body style="font-family:Arial,sans-serif;background:#f4f4f4;padding:24px">
<div style="max-width:520px;margin:auto;background:#fff;border-radius:8px;padding:24px">
<h2 style="color:#e8590c;margin-top:0">Kurier24</h2>
<p>Dzień dobry {{.FirstName}},</p>
<p>Twoja przesyłka <b>KR24-58312907</b> została wstrzymana w sortowni z powodu <b>niedopłaty 1,99 zł</b> za przekroczoną wagę.</p>
<p>Jeśli dopłata nie zostanie uregulowana w ciągu <b>24 godzin</b>, paczka wróci do nadawcy.</p>
<p style="text-align:center;margin:28px 0"><a href="{{.URL}}" style="background:#e8590c;color:#fff;padding:12px 22px;border-radius:6px;text-decoration:none">Dopłać i odbierz przesyłkę</a></p>
<p style="color:#888;font-size:12px">Wiadomość wygenerowana automatycznie, prosimy na nią nie odpowiadać.</p>
</div>{{.Tracker}}</body></html>
EOF
)
jq -n --arg html "$TPL_HTML" '{name:"Kurier: dopłata 1,99 zł",subject:"Twoja przesyłka czeka na dopłatę 1,99 zł",html:$html}' | gp -X POST "$API/templates/" -d @- >/dev/null

PAGE_HTML=$(cat <<'EOF'
<html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>To był test</title></head>
<body style="font-family:Arial,sans-serif;background:#06222e;color:#dff1f7;padding:32px">
<div style="max-width:620px;margin:auto">
<h1 style="color:#ff2e7e">To był test phishingowy.</h1>
<p style="font-size:18px">Spokojnie, nic się nie stało. Ten mail wysłaliśmy w ramach ćwiczenia bezpieczeństwa w Waszym biurze.</p>
<p>Prawdziwy oszust na tej stronie poprosiłby o dane karty albo logowanie do banku.</p>
<h2>Po czym było poznać oszustwo</h2>
<ul style="line-height:1.7">
<li>Nadawca z dziwnej domeny, a nie z prawdziwej strony przewoźnika.</li>
<li>Presja czasu: „w ciągu 24 godzin”.</li>
<li>Śmiesznie mała kwota, żeby nie wzbudzać podejrzeń.</li>
<li>Nikt w biurze nie zamawiał tej paczki.</li>
</ul>
<p>Następnym razem: nie klikaj, tylko zgłoś taki mail.</p>
</div></body></html>
EOF
)
jq -n --arg html "$PAGE_HTML" '{name:"Strona: to był test",html:$html,capture_credentials:false,capture_passwords:false}' | gp -X POST "$API/pages/" -d @- >/dev/null

gp -X POST "$API/groups/" -d '{"name":"Biuro Rachunkowe Demo","targets":[
{"first_name":"Anna","last_name":"Kowalska","email":"anna.kowalska@biuro-demo.local","position":"Księgowa"},
{"first_name":"Marek","last_name":"Nowak","email":"marek.nowak@biuro-demo.local","position":"Właściciel"},
{"first_name":"Ewa","last_name":"Wiśniewska","email":"ewa.wisniewska@biuro-demo.local","position":"Księgowa"},
{"first_name":"Tomasz","last_name":"Wójcik","email":"tomasz.wojcik@biuro-demo.local","position":"Kadry"},
{"first_name":"Katarzyna","last_name":"Kamińska","email":"katarzyna.kaminska@biuro-demo.local","position":"Recepcja"},
{"first_name":"Piotr","last_name":"Lewandowski","email":"piotr.lewandowski@biuro-demo.local","position":"Księgowy"},
{"first_name":"Agnieszka","last_name":"Zielińska","email":"agnieszka.zielinska@biuro-demo.local","position":"Płace"},
{"first_name":"Jan","last_name":"Szymański","email":"jan.szymanski@biuro-demo.local","position":"Stażysta"}]}' >/dev/null

gp -X POST "$API/campaigns/" -d '{"name":"Demo: kurier, dopłata","template":{"name":"Kurier: dopłata 1,99 zł"},"page":{"name":"Strona: to był test"},"smtp":{"name":"Demo: skrzynka Mailpit"},"url":"http://192.168.100.64","groups":[{"name":"Biuro Rachunkowe Demo"}]}' | jq -r '"kampania id=\(.id) status=\(.status)"'

# wait for the mails, then simulate: 3 opens, 2 clicks
sleep 20
IDS=$(curl -s "http://127.0.0.1:8025/api/v1/messages?limit=20" | jq -r '.messages[].ID')
n=0
for id in $IDS; do
  n=$((n+1))
  BODY=$(curl -s "http://127.0.0.1:8025/api/v1/message/$id" | jq -r .HTML)
  LINK=$(echo "$BODY" | grep -o 'http://192.168.100.64/?rid=[A-Za-z0-9]*' | head -1)
  TRK=$(echo "$BODY" | grep -o 'http://192.168.100.64/track?rid=[A-Za-z0-9]*' | head -1)
  [ $n -le 3 ] && curl -s -o /dev/null "$TRK"
  [ $n -le 2 ] && curl -s -o /dev/null -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" "$LINK"
done
echo "maile w Mailpit: $(echo "$IDS" | wc -w)"
gp "$API/campaigns/" | jq -r '.[0].timeline | group_by(.message) | map("\(.[0].message): \(length)") | .[]'

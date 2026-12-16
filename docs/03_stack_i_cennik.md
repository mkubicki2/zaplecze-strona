# Stack techniczny i cennik

## Zasada
Jeden powtarzalny zestaw u każdego klienta. Wszystko widać z jednego miejsca, alerty przychodzą same, większość pracy robi automat. Inaczej przy etacie nie dasz rady obsłużyć więcej niż 2-3 klientów.

## Centrum zarządzania (Twoje)
| Co | Narzędzie | Uwagi |
|---|---|---|
| Zdalne zarządzanie stanowiskami (RMM) + zdalny pulpit | Tactical RMM (open source, wbudowany MeshCentral) | skrypty, aktualizacje, inwentaryzacja, alerty. Na VPS, nie w domowym homelabie |
| Monitoring serwerów, NAS, sieci, łącza | Zabbix (znasz) albo Uptime Kuma do prostych sprawdzeń | alerty na Signal / Telegram |
| Hasła klientów | Vaultwarden (self-host) albo Bitwarden Teams | osobna kolekcja na klienta, 2FA |
| Dokumentacja klientów | Markdown w Git albo NetBox/Snipe-IT do sprzętu | to jest też dowód pracy przy wypowiedzeniu umowy |
| Zgłoszenia | skrzynka e-mail + prosty helpdesk (np. Zammad) | historia zgłoszeń = argument przy podwyżce |
| VPS | serwer w Polsce/UE (np. OVH, Hetzner), ok. 30-60 zł/mies. | szyfrowane kopie konfiguracji |
Uwaga: dane klientów nie trafiają do Twojego homelabu. Na VPS tylko zarządzanie, kopie idą do usługi klienta.

## U klienta
| Obszar | Standard | Koszt dla klienta |
|---|---|---|
| Kopie stanowisk i plików | NAS Synology + Active Backup for Business (bez licencji) albo Veeam Agent Free | NAS 2-dyskowy ok. 1500-2500 zł jednorazowo |
| Kopia offsite | Synology Hyper Backup / restic do Backblaze B2 lub Wasabi, szyfrowana, z niezmiennością (object lock) | kilkadziesiąt zł/mies. za kilkaset GB |
| Kopia M365 / Google | Active Backup for M365 / Google Workspace na tym samym NAS | 0 zł |
| Ochrona | Microsoft Defender (w Windows / M365 Business Premium) + BitLocker | w cenie systemu |
| Sieć | MikroTik (znasz) albo Ubiquiti: VLAN biuro/goście/IoT, WireGuard dla zdalnych | router 400-1200 zł |
| Zasilanie | UPS przy routerze i NAS | 400-800 zł |
| Poczta i pliki | Microsoft 365 Business Standard/Premium albo Google Workspace, 2FA wymuszone | licencje na klienta |

## Cennik (start)
Rynek: stała opieka nad 1-5 komputerami to zwykle 500-900 zł/mies. (kb.pl, dane z 2023): https://kb.pl/ceny/uslugi-specjalistyczne/cennik-uslug-informatycznych-zobacz-jakie-sa-koszty-podstawowych-uslug/

| Pozycja | Cena |
|---|---|
| Stanowisko (komputer/laptop + użytkownik) | 100 zł/mies. |
| Serwer lub NAS | 150 zł/mies. |
| Sieć biura (router, Wi-Fi, VPN) | 100 zł/mies. |
| Minimum abonamentu | 500 zł/mies. |
| Wdrożenie (jednorazowo) | 150 zł × stanowisko, min. 1000 zł |
| Prace dodatkowe / poza godzinami | 150 zł/h, po akceptacji wyceny |
| Dojazd poza 15 km | 1,50 zł/km |

Przykład: kancelaria, 4 stanowiska + NAS + sieć = 4×100 + 150 + 100 = **650 zł/mies.**, wdrożenie 1000 zł.
Przykład: biuro rachunkowe, 10 stanowisk + NAS + sieć = 1000 + 150 + 100 = **1250 zł/mies.**, wdrożenie 1500 zł.

Pierwsi 3 klienci (pilotaż): wdrożenie za pół ceny w zamian za opinię i zgodę na podanie nazwy. Abonament bez rabatu.

## Ile dasz radę obsłużyć
- Po wdrożeniu dobrze ustawiony klient na 5 stanowisk to ok. 2-4 h miesięcznie.
- Przy 8-10 h tygodniowo: realnie 6-8 klientów, czyli ok. 4-8 tys. zł/mies.
- Wdrożenia zjadają najwięcej czasu: maksymalnie jedno na raz.

## Formalności a skala
- Działalność nierejestrowana: limit ok. 10,8 tys. zł przychodu na kwartał (2026; sprawdź aktualną kwotę). To ok. 3,6 tys. zł/mies., czyli 3-5 małych klientów.
- Powyżej: JDG. Przy etacie na UoP społeczny ZUS z JDG zwykle nie jest obowiązkowy (gdy pensja ≥ minimalnej), płacisz zdrowotną. Sprawdź z księgową.
- Firmy często wolą fakturę VAT. Do limitu zwolnienia podmiotowego (200 tys. zł rocznie) możesz być zwolniony z VAT.
- Ubezpieczenie OC zawodowe IT: ok. kilkaset zł rocznie. Warto przed pierwszym klientem.

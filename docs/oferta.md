# Oferta: Zaplecze - bezpieczeństwo IT na autopilocie dla małych biur (nazwa robocza)

Dla kogo: kancelarie, biura rachunkowe, gabinety, małe i średnie firmy (2-30 stanowisk; powyżej 10 stanowisk także jako dodatkowa warstwa bezpieczeństwa obok dziennego wsparcia IT). Zielonka, Marki, Ząbki, Kobyłka, Wołomin, wschodnia Warszawa; zdalnie cała Polska.

Jedno zdanie: Zabezpieczam biuro raz porządnie, a potem automatyczny nadzór pilnuje go codziennie: wykrywa podejrzane logowania i ataki, sam instaluje aktualizacje, testuje kopie zapasowe. Co miesiąc dostajecie raport na jedną stronę, co zostało zatrzymane.

Pozycjonowanie: nie tylko „informatyk od drukarek” (choć z codziennymi kłopotami też pomagam zdalnie wieczorem), ale przede wszystkim bezpieczeństwo, nieusuwalne kopie i automatyzacja. Backup jest jednym z elementów, nie jedynym produktem. W mniejszych biurach (do 5-6 stanowisk) możliwy lekki start bez obowiązkowego zakupu NAS-a za 2500 zł (kopia na dysk + szyfrowana chmura z object lock), a wdrożenie Start można rozłożyć na raty.

## Produkty (ceny startowe, netto = brutto przy działalności nierejestrowanej)
| Produkt | Typ | Cena | Zawiera |
|---|---|---|---|
| Bezpłatny przegląd bezpieczeństwa | wejście | 0 zł, 60 min | sprawdzenie poczty (SPF/DKIM/DMARC, MFA), kopii, haseł, aktualizacji, sieci; lista ryzyk od najpoważniejszego |
| Start: zabezpieczenie biura | jednorazowo | od 1500 zł (do 5 st.), od 3000 zł (6-15 st.) | ochrona przed podmianą konta na fakturze (SPF/DKIM/DMARC, reguły poczty), MFA wszędzie, menedżer haseł, utwardzenie M365/Google Workspace, szyfrowanie laptopów, router i Wi-Fi gości, kopie 3-2-1, test phishingowy + 30 min szkolenia |
| Bezpieczne biuro (abonament) | co miesiąc | od 800 zł/mies. do 10 stanowisk, potem +60 zł/stanowisko | nadzór 24/7 z alertami (Wazuh / RMM), automatyczne aktualizacje, kopie z automatycznym testem odtworzenia, automatyczne odcięcie byłego pracownika, test phishingowy co kwartał, raport miesięczny, wsparcie zdalne pn-pt 16-20 i sob 9-13 |
| Bonus: automatyzacja pracy i AI | dla klientów abonamentu | wdrożenie od 3000 zł (n8n), z lokalnym AI od 8000 zł + sprzęt; utrzymanie od 300 zł/mies. | jedna czasochłonna czynność dopracowana do końca, pod branżę |

Dodatkowo: wsparcie przy ankietach bezpieczeństwa od kontrahentów (NIS2 / ustawa o KSC) - 150 zł/h. Przed publicznym użyciem argumentu NIS2 sprawdzić aktualny stan polskiej ustawy.

## Co dokładnie działa na autopilocie
| Automat | Narzędzie | Co widzi klient |
|---|---|---|
| Wykrywanie podejrzanych logowań, nowych kont admina, masowego szyfrowania plików, wyłączonego antywirusa | Wazuh (agent na każdym komputerze) | alert trafia do mnie, klient dostaje tylko informację „zatrzymane” |
| Aktualizacje systemu i programów | Tactical RMM / Wazuh | liczba łatek w raporcie |
| Kopie zapasowe + automatyczny test odtworzenia | Synology ABB / restic + skrypt testu | „test odtworzenia: OK, 12 min” w raporcie |
| Odejście pracownika | n8n: blokada kont, zmiana haseł współdzielonych, przekierowanie poczty | jedno kliknięcie / jeden mail |
| Raport miesięczny | n8n + dane z Wazuh, RMM, backupu | PDF na jedną stronę |
| Test phishingowy | GoPhish | kto kliknął, kto zgłosił; bez wytykania palcami |

## Bonus: automatyzacja pracy i AI, pod branżę
Zasada: jedna czynność, która zjada najwięcej godzin, dopracowana do końca, potem kolejne.
| Branża | Przykładowe automatyzacje |
|---|---|
| Kancelaria | streszczenie umowy z terminami i karami; szkic wezwania/odpowiedzi z akt; szukanie w archiwum spraw pytaniem |
| Biuro rachunkowe | faktury z maila rozpoznane i opisane do księgowania; lista braków w dokumentach klienta; odpowiedzi na powtarzalne pytania |
| Gabinet | notatka z wizyty z dyktowania; przypomnienia i odpowiedzi dla pacjentów; szukanie w procedurach i cennikach |
| Budowlanka / nieruchomości | dane z ofert i kosztorysów PDF do Excela; porównanie ofert podwykonawców; opisy ogłoszeń i maile w stylu firmy |
Uczciwie: AI robi szkice i wyciąga dane, decyzję i podpis zostawia człowiekowi.

## Demo na pierwsze spotkanie (homelab)
- GoPhish + Mailpit: kontrolowany fałszywy mail „od kuriera”, klik, panel z wynikami.
- Wazuh: próba włamania (zgadywanie hasła) i alert na żywo w panelu.
- Opis i scenariusz: outsourcing-it/05_demo_bezpieczenstwo.md

## Jak to działa
1. Bezpłatny przegląd (60 min): lista ryzyk od najpoważniejszych.
2. Start: jednorazowe zabezpieczenie, 1-2 tygodnie, wieczorami i w soboty.
3. Abonament: automaty pilnują codziennie, alerty idą do mnie, raport co miesiąc.
4. Bonus: automatyzacja pracy dla tych, którzy już ufają.

## Dlaczego ja
- 7 lat utrzymania systemów o podwyższonych wymaganiach bezpieczeństwa: klastry wysokiej dostępności, szyfrowanie, monitoring, audyty.
- Jedna osoba, która zna Twoje biuro. Bez infolinii.
- (NIE podawać na stronie: poświadczeń, ABW, nazwy pracodawcy, LI.)

## Uczciwie
- Alerty zbierane całą dobę, reakcja pn-pt 16-20 i sob 9-13; krytyczne (np. podejrzenie ransomware) - blokada procesu przez ochronę punktu końcowego + pilny alert i kontakt tego samego dnia (bez ryzykownego, w pełni automatycznego odcinania sieci w dzień, które przy fałszywym alarmie mogłoby zablokować pracę biura). Bez dyżurów nocnych.
- Lokalne AI jest słabsze od ChatGPT/Claude. Dobre do streszczeń, szukania w dokumentach, szkiców. Słabe do skomplikowanych analiz prawnych i liczenia. Na rynku lokalnym szybciej sprzedają się lekkie automatyzacje procesów (n8n od 3000 zł) niż ciężkie serwery z lokalnym GPU.
- Przed wejściem do obcych kancelarii/biur rachunkowych: gotowy wzór umowy powierzenia danych (RODO) i OC zawodowe IT.

## Do uzupełnienia przed startem
- Nazwa (sprawdzić CEIDG/KRS i domenę), telefon, e-mail, domena.
- Wzór umowy abonamentowej (outsourcing-it/02) - zaktualizować zakres o nadzór i raport.
- Cennik w outsourcing-it/03_stack_i_cennik.md jest jeszcze stary (100 zł/stanowisko).

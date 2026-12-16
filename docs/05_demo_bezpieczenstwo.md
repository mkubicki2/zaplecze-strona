# Demo bezpieczeństwa na pierwsze spotkanie

Dwa pokazy, oba w homelabie na moxik2, dostępne tylko w sieci domowej (LAN). Na spotkanie poza domem: laptop + WireGuard/Tailscale do domu albo nagranie ekranu.

| Co | Gdzie | Kontener |
|---|---|---|
| Panel GoPhish (kampanie phishingowe) | https://192.168.100.64:3333 | CT116 `demo-phish` |
| Skrzynka z fałszywymi mailami (Mailpit) | http://192.168.100.64:8025 | CT116 |
| Strona „to był test” (po kliknięciu w link) | http://192.168.100.64 | CT116 |
| Panel Wazuh (alerty) | https://192.168.100.66 | CT117 `demo-wazuh` |
| „Komputer biura” z agentem Wazuh | agent `biuro-komputer-1` = CT116 | CT116 |

Hasła: GoPhish `/root/gophish-initial-password.txt` na CT116 (login `admin`, przy pierwszym logowaniu wymusza zmianę). Wazuh: `/root/wazuh-install-files.tar` na CT117 (`wazuh-passwords.txt`, login `admin`). Haseł nie trzymać w tym repo.

## Pokaz 1: test phishingowy (5 minut)
1. Otwórz Mailpit: skrzynka „Biura Rachunkowego Demo”, 8 maili „Twoja przesyłka czeka na dopłatę 1,99 zł” od fikcyjnego Kurier24.
2. Pokaż jeden mail: wygląda wiarygodnie, presja czasu, mała kwota.
3. Kliknij przycisk: strona „To był test phishingowy” z listą, po czym poznać oszustwo.
4. Otwórz GoPhish -> Campaigns -> „Demo: kurier, dopłata”: oś czasu, kto otworzył i kto kliknął (3 otwarcia, 2 kliknięcia + Twój klik).
5. Puenta: „W prawdziwym biurze średnio klika co trzecia-czwarta osoba. Po kilku testach i krótkim szkoleniu wyraźnie mniej. Wyniki omawiamy bez wskazywania palcem.”

Nowa kampania na kolejne spotkanie: GoPhish -> Campaigns -> Copy (te same: szablon, strona, profil „Demo: skrzynka Mailpit”, grupa). URL: http://192.168.100.64

## Pokaz 2: atak i alert na żywo (5 minut)
1. Otwórz panel Wazuh -> Threat Hunting / Security events, filtr: agent `biuro-komputer-1`, ostatnie 15 minut.
2. W terminalu uruchom atak:
   ```
   ssh root@192.168.100.29 /root/zaplecze-demo/atak.sh
   ```
   Skrypt robi dwie rzeczy: 12 prób zgadnięcia hasła po SSH i zmianę nazw 12 „faktur” na `*.zaszyfrowane` (udawany ransomware).
3. Po ok. 30-60 s w panelu pojawiają się alerty:
   - logowanie na nieistniejące konto i „brute force” (zgadywanie hasła),
   - pliki faktur zmienione i usunięte (monitorowanie plików),
   - **RANSOMWARE: masowe szyfrowanie plików** (reguła 100201, poziom 14).
   Sprawdzone 2026-12-16: 21x nieistniejący użytkownik, 1x brute force (5712), 12x plik usunięty, 10x „podejrzany plik zaszyfrowany”, 2x RANSOMWARE (poziom 14).
4. Bonus do pokazania: Wazuh -> Configuration Assessment. „Komputer biura” ma 45% zgodności z benchmarkiem CIS i listę konkretnych rzeczy do poprawy. Dobre wejście do oferty Start.
5. Puenta: „Ten alert dostaję ja, nie Wy. W wersji produkcyjnej komputer jest automatycznie odcinany od sieci, zanim zaszyfruje serwer.”
5. Po pokazie: `ssh root@192.168.100.29 /root/zaplecze-demo/reset.sh` (przywraca faktury).

## Uczciwie, czego demo nie pokazuje
- Agent działa na Linuksie (kontener). U klientów to będą głównie Windowsy; agent Wazuh na Windows działa tak samo, ale warto mieć w demo jedną maszynę wirtualną z Windows.
- Automatyczna izolacja komputera (active response) nie jest skonfigurowana w demo.
- Maile nie wychodzą poza CT116: GoPhish wysyła tylko do Mailpit.

## Zasoby
- CT116: 1 rdzeń, 1 GB RAM, 8 GB dysku. CT117: 4 rdzenie, 6 GB RAM, 50 GB dysku. Oba na moxik2, onboot=1.
- Jeśli RAM na moxik2 będzie potrzebny: `pct stop 117` między pokazami.

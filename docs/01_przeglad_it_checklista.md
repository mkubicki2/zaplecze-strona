# Bezpłatny przegląd IT - checklista (60 min u klienta)

Cel: znaleźć 3-5 realnych ryzyk, pokazać je po ludzku i wycenić abonament. Nie naprawiać niczego za darmo na miejscu.
Narzędzia: laptop, `nmap`, zdjęcia telefonem (szafa, router, kable), ten formularz.

## 1. Rozmowa z właścicielem (10 min)
- [ ] Ile stanowisk, ile osób, kto pracuje zdalnie?
- [ ] Co jest najważniejsze: program księgowy/gabinetowy, poczta, pliki, drukarka?
- [ ] Ile kosztuje dzień przestoju? (zapisz kwotę - użyjesz jej w wycenie)
- [ ] Kto teraz zajmuje się IT? (szwagier, firma, nikt)
- [ ] Ostatnia awaria: co się stało, ile trwała?
- [ ] Czy przetwarzacie dane wrażliwe (zdrowie, dane klientów kancelarii, PESEL)?

## 2. Kopie zapasowe (najważniejsze)
- [ ] Czy jest kopia? Czego, gdzie, jak często?
- [ ] Czy jakaś kopia jest poza biurem (offsite)?
- [ ] Czy kopia jest odporna na ransomware (offline, niezmienialna, inne konto)?
- [ ] Kiedy ostatnio ktoś odtworzył plik z kopii? (zwykle: nigdy)
- [ ] Poczta i pliki w chmurze (M365/Google): czy jest ich kopia?

## 3. Konta i hasła
- [ ] Wspólne konta/hasła na stanowiskach?
- [ ] Hasła na karteczkach, w przeglądarce, w Excelu?
- [ ] Logowanie dwuskładnikowe do poczty i bankowości?
- [ ] Czy byli pracownicy nadal mają dostęp (poczta, chmura, VPN)?
- [ ] Kto ma hasło administratora do routera, NAS, Microsoft 365?

## 4. Stanowiska
- [ ] System i wersja (Windows 10 bez wsparcia od 10.2025 = ryzyko)
- [ ] Aktualizacje włączone i działające?
- [ ] Antywirus / Defender aktywny?
- [ ] Szyfrowanie dysków laptopów (BitLocker)?
- [ ] Użytkownicy pracują na kontach administratora?

## 5. Sieć
- [ ] Router: model, wiek, firmware, domyślne hasło?
- [ ] Wi-Fi: WPA2/WPA3, osobna sieć dla gości?
- [ ] Skan `nmap` sieci biura: otwarte porty, stare urządzenia (drukarki, kamery, NAS wystawiony do internetu)
- [ ] Zdalny dostęp: jak pracownicy łączą się z domu (RDP wystawiony do internetu = czerwony alarm)?
- [ ] UPS przy routerze i serwerze/NAS?

## 6. Serwer / NAS / pliki
- [ ] Gdzie leżą wspólne pliki?
- [ ] Wiek i stan dysków (SMART), RAID?
- [ ] Uprawnienia do folderów (czy wszyscy widzą wszystko)?

## 7. RODO i dokumentacja
- [ ] Czy jest spis sprzętu, haseł, licencji?
- [ ] Umowy powierzenia z dostawcami IT?
- [ ] Procedura na zgubiony laptop / wysłany zły mail?

## Raport dla klienta (wysłać w ciągu 2 dni)
Jedna strona:
1. **3-5 ryzyk od najpoważniejszego**, każde jednym zdaniem: co może się stać i ile to kosztuje (użyj kwoty dnia przestoju).
2. **Co zrobię w pierwszym miesiącu** (wdrożenie).
3. **Cena**: wdrożenie jednorazowo + abonament (patrz `03_stack_i_cennik.md`).
4. Termin ważności oferty: 14 dni.

Typowe znaleziska w małych biurach (żeby wiedzieć, czego szukać): brak kopii offsite, nigdy nietestowana kopia, RDP wystawiony do internetu, wspólne hasło do wszystkiego, Windows 10, router od operatora z domyślnym hasłem, byli pracownicy z dostępem do poczty.

# Zaplecze - strona

Strona oferty „Zaplecze": kopie zapasowe, bezpieczeństwo i wsparcie IT dla małych biur, z AI w biurze jako bonusem.
Statyczny HTML + grafiki w `site/img/`, bez builda i bez zależności JS (poza fontami Google).

Na żywo: https://zaplecze.koteuaki.cc (oznaczona `noindex` do czasu podania prawdziwych danych kontaktowych).

## Struktura
| Ścieżka | Co to jest |
|---|---|
| `site/index.html` | cała strona (HTML, CSS, lekki JS, JSON-LD) |
| `site/img/` | autorskie grafiki sekcji (`hero-office.jpg`, `ochrona-biura.jpg`, `automatyzacja-ai.jpg`, `przeglad-biura.jpg`) |
| `deploy/nginx-zaplecze.conf` | konfiguracja nginx w kontenerze (`/etc/nginx/sites-available/zaplecze`) |
| `deploy/traefik-zaplecze.yml` | trasa Traefika (`/etc/traefik/conf.d/zaplecze.yml` na CT105) |
| `deploy/deploy.sh` | wgrywa `site/` (HTML + grafiki) na serwer i sprawdza stronę publicznie |
| `docs/` | oferta, checklista przeglądu, wzór umowy, stack i cennik, pozyskiwanie klientów, scenariusz demo |
| `demo/` | skrypty demo bezpieczeństwa: GoPhish + Mailpit (CT116), agent Wazuh, reguła „ransomware”, atak i reset |

Hasła do paneli demo nie są w repo (leżą w `/root` na CT116 i CT117, patrz `docs/05_demo_bezpieczenstwo.md`).

## Gdzie to działa
```
Internet -> Cloudflare (tunel, zaplecze.koteuaki.cc)
         -> Traefik (CT105 na moxik, 127.0.0.1:80)
         -> nginx (CT114 "zaplecze" na moxik2, 192.168.100.62:80)
```
- CT114: Debian 13, 1 rdzeń, 512 MB RAM, dysk 4 GB, unprivileged, onboot.
- Pliki strony: `/var/www/zaplecze/`. Poprzednia wersja po każdym wdrożeniu: `/var/www/zaplecze/.index.html.prev`.
- Hostname w tunelu Cloudflare jest ustawiony w panelu Zero Trust (Networks -> Tunnels -> Public Hostname -> `http://127.0.0.1:80`).

## Zmiana strony
1. Edytuj `site/index.html` i obejrzyj lokalnie w przeglądarce.
2. `sh deploy/deploy.sh`
3. Commit i push.

## Do zrobienia przed startem
- Nazwa firmy i własna domena (zamiast `zaplecze.koteuaki.cc`).
- Telefon i e-mail w sekcji Kontakt (klikalne `tel:` i `mailto:`) oraz w danych strukturalnych JSON-LD.
- Uzupełnienie docelowej domeny w `canonical`, `og:url`, `og:image` (grafika 1200×630) oraz usunięcie `<meta name="robots" content="noindex, nofollow">`.
- Dodanie `robots.txt` i `sitemap.xml` (wraz z ich wdrażaniem w `deploy/deploy.sh`) oraz podpięcie Google Search Console i Profilu Firmy w Google.
- Włączenie „Always Use HTTPS" w Cloudflare.

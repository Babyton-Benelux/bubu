# BuBu – instructies voor Claude

Lees dit eerst bij elke sessie. Eigenaar: Joris (Babyton Benelux / Malin Agency). Communiceer in het Nederlands.

## Wat is BuBu
Poets-, weer- en tandjesapp voor ouders, van Babyton Benelux. Een gratis marketingtool die ouders helpt poetsen en doorverwijst naar de mondverzorging van Babyton.
- Installeerbare web-app (PWA) die offline werkt.
- Live op **bubu.babyton.be** via GitHub Pages (branch `main`, map `/`). Elke push naar `main` staat binnen een minuut live. Er is geen testomgeving.
- De repo is publiek en GitHub Pages toont elk bestand, dus zet hier nooit iets vertrouwelijks in.

## Structuur
| Bestand | Rol |
| --- | --- |
| `index.html` | De hele app: HTML, CSS en JS in één bestand (±1.600 regels). **Enige bron.** |
| `world/index.html` | EN/ES-editie. **Gegenereerd**, nooit rechtstreeks aanpassen. |
| `tr/index.html` | Turkse editie. **Gegenereerd**, nooit rechtstreeks aanpassen. |
| `build-editions.sh` | Maakt `world/` en `tr/` uit `index.html` (alleen de paden worden aangepast). Met `--bump` eerst versie +1. |
| `.github/workflows/build.yml` | Draait `build-editions.sh --bump` bij elke push naar `main` en zet het resultaat terug. |
| `sw.js` | Service worker voor offline gebruik. Bevat `VERSION`. |
| `manifest.webmanifest` | App-naam, iconen, kleuren. |
| `img/` | Logo, iconen, monsters (`m-<kleur>.png`). |
| `snd/` | Geluiden. |
| `promo/` | Promobeelden en QR-code. Wordt niet in de app gebruikt. |
| `README.md` | Uitleg voor mensen: online zetten en snel aanpassen. |

## Werkwijze bij elke wijziging
1. Pas alleen `index.html` aan (en indien nodig `sw.js`, `manifest.webmanifest` of beelden).
2. `world/`, `tr/` en het versienummer doet GitHub Actions (`.github/workflows/build.yml`) vanzelf bij elke push naar `main` die de app raakt: `VERSION` in `sw.js` en `versie N` onderaan gaan +1, en `build-editions.sh` bouwt `world/` en `tr/` opnieuw. Verhoog de versie dus niet met de hand. Lokaal testen van de edities: `sh build-editions.sh` (zonder `--bump`).
3. Werk op de sessiebranch en zet het daarna ook op `main` (Joris heeft daar akkoord voor gegeven). De Action zet er nog een eigen commit bovenop: haal `main` dus binnen (`git fetch origin main && git merge origin/main`) voor je verder werkt.
4. Nieuwe of gewijzigde tekst komt in alle vijf de talen in `const T={`: `nl`, `fr`, `en`, `es`, `tr`. `t()` valt terug op `en` en daarna `nl`, dus een ontbrekende vertaling valt niet op. Laat dat niet gebeuren.
5. Maak per wijziging een aparte commit met een duidelijke Nederlandse omschrijving.
6. Gebruik geen bundler of framework, en splits het bestand niet op zonder overleg.

## Edities (bepaald door het pad, `const ED`)
| Pad | Editie | Talen | Shoplinks | Instagram | Google Analytics |
| --- | --- | --- | --- | --- | --- |
| `/` | `be` | nl, fr | babyton.be (`const SHOP`) | @babytonbenelux | ja (`GA_ID`, na toestemming) |
| `/world` | `world` | en, es | babyton.world | @babyton | nee |
| `/tr` | `tr` | tr | babyton.world | @babyton | nee |

## Waar staat wat in `index.html`
Zoek op deze namen:
- `const T={` – alle teksten per taal, inclusief de privacyverklaring per taal.
- `const SHOP=` – shoplinks (alleen voor de `be`-editie).
- `const FILMS=[` – de 5 eigen inhoudsopties per leeftijd.
- `const YT=` / `const YTN=` – YouTube-kanalen per leeftijdsgroep (zelfde volgorde als `FILMS`).
- `const GA_ID=` – Google Analytics (alleen `be`). Leeg betekent nooit laden.
- `const TOTAL=120` – de poetstimer (2 minuten).
- `function award()` – een sticker toekennen.
- `const MONS=[` – de monsters (Bubu, Coco, …) met hun teksten.
- `const TABS=` – de vier tabs: poetsen, stickers, seizoen (weer), tandjes.
- Weer: Open-Meteo (`api.open-meteo.com`, `geocoding-api.open-meteo.com`), zonder sleutel.

## Opslag (alleen op het toestel, `localStorage`)
- Alles staat lokaal onder sleutels `bt-…`. Er is geen server en er zijn geen accounts.
- Maximaal 3 kinderen, met alleen avatar, naam en geboortemaand/-jaar (`bt-kids`).
- Per kind: `bt-cal`, `bt-teeth`, `bt-spit`, `bt-t20`, `bt-film`. Die krijgen het achtervoegsel `-<kind-id>`.
- Verander geen bestaande sleutelnamen. Anders verliezen gebruikers hun stickers en tandjeskaart.

## Vaste beslissingen (niet wijzigen zonder akkoord van Joris)
- **Stickers zijn alleen te verdienen door de timer van 2 minuten volledig af te maken.** Handmatig afvinken bestaat niet. Er is maximaal 1 ochtendsticker (vóór 14u) en 1 avondsticker per dag.
- **Maandelijkse stickerkalender** als overzicht. Demostickers zijn alleen een voorbeeld en worden nooit als echte stickers bewaard.
- **5 eigen inhoudsopties**, van baby bezighouden tot visueel tellen: Muziekdoosje (0–1), Monster Jacob (1–2), Bubbelbad met Coco (2–3), Tel de tandjes (2–4) en Tellen met monsters (3–6). De app kiest automatisch volgens de leeftijd. "Iets anders kiezen" geldt alleen voor die ene keer.
- **Onder 2 jaar alleen muziek**, geen video.
- **YouTube** start alleen via de YouTube-knop, wordt nooit bewaard en gebruikt `youtube-nocookie.com`.
- **YouTube onder 2 jaar mag blijven:** de YouTube-knop biedt ook kanalen voor 0–1 (Hey Bear Sensory) en 1–2 (Bumba NL). De eigen inhoud blijft onder 2 jaar alleen muziek. (Akkoord Joris, 14/12/2026.)
- **Privacy:** Google Analytics laadt alleen na toestemming (`bt-consent`), met `anonymize_ip`.

## Open punten
- **Privacyverklaring EN/ES/TR (`/world`, `/tr`).** Bedrijfsnaam, adres, registratienummer en e-mail blijven placeholders (`<span class="ph">`): daar komt later een ander bedrijf. Vul ze niet in met de gegevens van Babyton Benelux; wacht op de gegevens van Joris. NL/FR is ingevuld (Malin Agency Comm.V (Babyton Benelux), Lepelemstraat 32, 8421 Vlissegem, BE 0826.640.928, hello@babyton.be).

# Vital Mpact

Marketing website for **Vital Mpact** — a fitness gym, basketball court, and pickleball court under one roof, plus wellness & recovery and skills training, at 57 P. Tuazon Blvd., Brgy. San Martin de Porres, Cubao, Quezon City — plus the preserved source of a member-management system.

> It's Vital. Cre8 an Impact.

```
site/         → the public website (deploy this)
dashboard/    → PHP QR-attendance & membership system, preserved for future development (NOT deployed)
CONTENT.md    → every business fact on the site, real vs. placeholder, and where to replace it
.impeccable.md → the design brief (audience, brand personality, aesthetic direction) behind the UI
```

## Brand

| | |
|---|---|
| **Category** | Basketball Court (multi-facility: Fitness Gym, Basketball Court, Pickleball Court, Wellness & Recovery, Skills Training) |
| **Tagline** | "It's Vital. Cre8 an Impact." |
| **Address** | 57 P. Tuazon Blvd., Brgy. San Martin de Porres, Cubao, Quezon City, Philippines 1111 |
| **Phone / WhatsApp** | 0917 318 1838 |
| **Email** | vmsportsfitness@gmail.com |
| **Instagram** | [@vitalmpactph](https://www.instagram.com/vitalmpactph/) — 12K followers, Meta-verified |
| **Hours** | Open now — no specific opening/closing times were supplied in the brand data, so none are shown. The site points visitors to phone/WhatsApp to confirm same-day hours instead of guessing. See [`CONTENT.md`](CONTENT.md). |
| **Est.** | June 2025 |

- **Palette**: pixel-sampled directly from `Vital Mpact logo.jpg` via a full-image color-cluster scan (not eyeballed) — the logo's V/M mark is an **orange→red gradient**, not a flat color, so `--brand-gradient` (`oklch(65.5% 0.201 41)` → `oklch(56.1% 0.221 30.6)`) is the site's primary accent, reused literally in gradient text, tile borders, CTA fills, and hover states. Near-black `--ink` (`oklch(15.9% 0 90)`) sampled from the mark's legs and the "MPACT" wordmark. Full derivation in [`CONTENT.md`](CONTENT.md).
- **Type**: Poppins (display, 700–900) + Figtree (body/UI, 400–700), loaded via Google Fonts — Poppins matched to the logo wordmark's bold, geometric, pointed-apex letterforms; Figtree chosen as a warmer, less-ubiquitous body grotesk than the Inter/DM Sans default.
- **Layout**: a non-crowded **Bento grid** of rounded tiles at varying spans — the featured tile in each grid (hero photo, Fitness Gym, the map) is deliberately larger; size communicates hierarchy instead of a uniform card wall. Full design rationale in [`.impeccable.md`](.impeccable.md).

## Architecture

The repo is two independent, unconnected projects sharing one directory. Each follows OOP separation of concerns appropriate to its own runtime — a static frontend doesn't need PHP-style layered services, so `site/` uses small single-purpose ES6 classes across a strict **Models → Services → Components** split instead of forcing a server-side pattern onto client JS.

```mermaid
flowchart TB
    subgraph site["site/ — static frontend (deployed)"]
        HTML["index.html<br/>content + markup, Bento grid structure"]
        CSS["css/main.css<br/>design tokens, brand-gradient, bento-grid system"]
        subgraph JS["js/ — OOP layers (ES6 classes)"]
            App["App<br/>(app.js — composition root)"]
            subgraph Components["components/"]
                Nav["NavController<br/>header scroll + mobile menu"]
                Reveal["ScrollReveal<br/>IntersectionObserver stagger-reveal"]
                Map["LazyMap<br/>defers the Google Maps embed"]
            end
            subgraph Services["services/"]
                MapSvc["MapLinkService<br/>builds map URLs — pure logic, no DOM"]
            end
            subgraph Models["models/"]
                Brand["BrandProfile<br/>frozen brand data: address, phone, email"]
            end
        end
        App --> Nav
        App --> Reveal
        App --> Map
        Map --> MapSvc
        MapSvc --> Brand
    end

    subgraph dashboard["dashboard/ — PHP app (not deployed, future phase)"]
        Controllers["Controllers<br/>Auth, Dashboard, Member, Attendance"]
        Services2["Services<br/>business logic"]
        Repositories["Repositories<br/>data access"]
        Core["Core<br/>Auth, Session, Database, Csrf, Validator, Logger, RateLimiter"]
        Controllers --> Services2 --> Repositories --> Core
    end
```

- **`site/`** — pure HTML/CSS/JS, no build step, no framework. Content stays in static HTML (best for SEO and no-JS resilience); JS only owns *behavior*, and CSS carries zero inline `style="..."` presentational rules (only the `--i` stagger-index custom property used by `[data-reveal]` appears inline, by design — it's data, not styling). Each behavior is its own class with an `init()` entry point; `js/app.js` is the composition root that wires them up.
  - **Models** (`js/models/`) — `BrandProfile` is the single frozen source of truth for the brand facts a Service/Component actually needs to compute something from (name, phone, email, address).
  - **Services** (`js/services/`) — pure business logic with no DOM access: `MapLinkService` turns a `BrandProfile` into Google Maps embed/directions URLs. No other Service exists because no other piece of the site needs runtime-computed logic — `tel:`/`wa.me:`/`mailto:` links are static content, exactly like the rest of the page copy.
  - **Components** (`js/components/`) — UI behavior tied to the DOM: `NavController` (mobile nav + scroll shadow), `ScrollReveal` (IntersectionObserver stagger-reveal, drives every `[data-reveal]` tile), `LazyMap` (defers the Google Maps iframe until the Visit section is scrolled into view, using `MapLinkService` + `BrandProfile`).
- **`dashboard/`** — a complete PHP application (QR check-in, attendance tracking, member management, admin dashboard) already organized as Controllers → Services → Repositories → Core. It predates this rebrand, already satisfies the OOP bar, carries no brand-specific styling, and is kept untouched and disconnected from the website.

## The website (`site/`)

**Run locally**

```sh
cd site
python -m http.server 8080
# open http://localhost:8080
```

(Or point any static server — Laragon, `php -S`, etc. — at the `site/` folder. No dependencies to install.)

**Deploy**

Upload the contents of `site/` to any static host:

- **Cloudflare Pages (direct upload):** dashboard → Workers & Pages → Create → Pages → *Upload assets* → drag the `site/` folder in. Security headers and asset caching are handled by `site/_headers`.
- Any other static host (Netlify drop, shared hosting, etc.) works the same way — the folder is self-contained.

Only `site/` is published; `dashboard/` never ships.

## The dashboard (`dashboard/`)

A complete PHP application (QR check-in, attendance tracking, member management, admin dashboard) kept intact for a future phase. It is not wired to the website in any way and carries no brand-specific styling to update.

**Requirements**: PHP 8.0+, MySQL 8+, Composer 2+.

**Local setup**

```sh
cd dashboard
composer install                       # restores vendor/ from composer.lock
cp .env.example .env                   # then fill in real DB/SMTP/app secrets
# import database/schema.sql (and database/seed.sql for sample data) into MySQL
php -S localhost:8000 -t public        # or point Apache/Nginx at dashboard/public
```

Full setup, Docker, and production checklist: see `dashboard/docs/setup.md` and the rest of `dashboard/docs/`.

## Before launch

- Replace every placeholder listed in [`CONTENT.md`](CONTENT.md): real venue/court photography in place of the stock photos currently used (the Pickleball Court photo is a racket-sport stand-in and is the top-priority replacement — no verified pickleball-specific stock photo was available at build time), confirmed exact opening/closing hours, and a confirmed Messenger/Facebook profile URL (the site currently links to a Facebook page *search* for the exact business name, not a direct profile, since no URL was supplied).
- Fonts are currently loaded from Google Fonts (`<link>` in `<head>`); self-host the Poppins/Figtree woff2 files under `site/assets/fonts/` if you want a fully dependency-free deploy, same pattern the CSS already expects.

## Repository history

Git history was reset as part of this rebrand — this is the first commit under the Vital Mpact brand. The prior RK Fitness history was preserved as a local bundle before the reset (outside this repo) rather than deleted outright. No remote is configured on this fresh repository; re-add `origin` yourself (`git remote add origin <url>`) if you want to push it.
#   V i t a l - M p a c t  
 
# Website content — what's real, what's placeholder

Business facts below come from the brand data payload supplied for **Vital Mpact** and are live on the site (including the JSON-LD block in `<head>` of `site/index.html`). Nothing beyond this payload is invented — no exact opening/closing hours, class list, coach names, equipment inventory, or pricing.

## Real business facts (already on the site)

| Fact | Value used |
|---|---|
| Business name | `Vital Mpact` |
| Category | Basketball Court (multi-facility: Fitness Gym, Basketball Court, Pickleball Court, Wellness & Recovery, Skills Training) |
| Tagline | `It's Vital. Cre8 an Impact.` — used directly as the hero headline, with the "8" set in the brand gradient to echo the logo's own treatment of that character |
| Bio | "A perfect space where fitness and wellness meets sports" — used as the About section's lede |
| Specialties | Wellness & Recovery, Strength & Conditioning, Gym Memberships, Pickleball Court Rental, Basketball Court Rental — shown as the About section's pill list and as the five Specialties bento tiles |
| Operating hours | `Open now` — this is all the brand payload states. No specific opening/closing clock times were supplied, so none are shown or implied anywhere on the site. FAQ and contact tiles point visitors to phone/WhatsApp to confirm same-day hours instead. |
| Address | 57 P. Tuazon Blvd., Brgy. San Martin de Porres, Cubao, Quezon City, Philippines 1111 |
| Phone | `0917 318 1838` (`tel:+639173181838`) |
| WhatsApp | `+63 917 318 1838` → linked as `https://wa.me/639173181838` |
| Email | `vmsportsfitness@gmail.com` |
| Instagram | `@vitalmpactph` — a **real, confirmed handle**, linked directly to `instagram.com/vitalmpactph` (unlike the previous RK Fitness rebrand on this repo, this one has a real social URL, not just a name) |
| Messenger | `Vital Mpact` — this is a **name**, not a URL. No confirmed profile link was supplied, so "Message on Facebook" links to a **Facebook page search** for that exact name (`facebook.com/search/pages/?q=Vital%20Mpact`) rather than a guessed direct profile URL. Replace with the real page link as soon as it's confirmed. |
| Meta verified | `true` — shown as a "Meta ✓" stat tile in the hero |
| Followers | `12K` (Instagram) — shown as a stat tile, linked to the real handle above |
| Rating | "Not yet rated (0 Reviews)" — **not shown on the site**. A venue's zero-review count reads as a weakness stated baldly; since the brand is only weeks old at time of writing, this is framed instead through the "Est. 2025 / now open" stat tile, which is true and avoids drawing attention to an absence of reviews without misrepresenting it either. |
| Founded | `June 16, 2025` → shown as "Est. 2025" in the hero |

## Placeholders still to replace

| Item | Where | Note |
|---|---|---|
| Photography | `site/assets/img/*.jpg` | Stock photography (Unsplash License, free for commercial use, no attribution required). **Not real photos of this specific venue.** See the source table below. Replace with real Cubao venue/court photography when available — same filenames keep the CSS treatment and layout intact. |
| Pickleball photo | `site/assets/img/pickleball-court.jpg` | No pickleball-specific stock photo could be verified available at build time — this is a tennis-ball macro shot used as a generic racket-sport stand-in. **Flag for priority replacement** with a real pickleball court/paddle photo before launch — it's the least accurate placeholder on the site. |
| Exact hours | Hero status tile, FAQ | Only "Open now" was supplied — no opening/closing times. Confirm real hours and add them once known. |
| Messenger / Facebook URL | Visit section, footer | See "Messenger" row above — currently a search link, not a confirmed direct profile URL. |
| Program / class list, pricing, coach names | not on site | None were provided in the brand payload — nothing invented. FAQ points visitors to ask in person, by phone, or by WhatsApp. |
| Canonical/OG URL | `<head>` of `site/index.html` | No domain was provided, so no `<link rel="canonical">` or `og:url` is set. Add both once there's a real domain. |

### Stock photo sources

All fetched from Unsplash's CDN (Unsplash License — free for commercial use, no attribution required), visually verified against their intended subject before selection (not chosen from filenames/IDs alone), and re-encoded for web delivery at 1800px wide:

| File | Used for | Source photo ID |
|---|---|---|
| `hero-impact.jpg` | Hero large tile | `photo-1546519638-68e109498ffc` |
| `basketball-court.jpg` | Specialties — Basketball Court | `photo-1519861531473-9200262188bf` |
| `gym-strength.jpg` | Specialties — Fitness Gym | `photo-1517836357463-d25dfeac3438` |
| `wellness-recovery.jpg` | Specialties — Wellness & Recovery | `photo-1544367567-0f2fcb009e0b` |
| `skills-training.jpg` | Specialties — Skills Training | `photo-1599058917765-a780eda07a3e` |
| `pickleball-court.jpg` | Specialties — Pickleball Court | `photo-1587280501635-68a0e82cd5ff` (racket-sport stand-in — see note above) |
| `facility-interior.jpg` | About section | `photo-1518611012118-696072aa579a` |
| `facility-detail.jpg` | Closing CTA band | `photo-1526506118085-60ce8714f8c5` |
| `gym-training.jpg` | spare / alternate crop, not currently placed on the page | `photo-1571019613454-1cb2f99b2d8b` |
| `equipment-detail.jpg` | spare / alternate crop, not currently placed on the page | `photo-1591117207239-788bf8de6c3b` |

## Logo & brand assets

- Source logo: `Vital Mpact logo.jpg`, supplied by the client — a bold "V/M" monogram in an orange→red diagonal gradient over a black/white "MPACT" wordmark, with "VITAL MPACT" as the primary wordmark and "IT'S VITAL. CRE8 AN IMPACT." as the tagline lockup, all on white. Preserved at `site/assets/img/vital-mpact-logo-source.jpg`.
- `site/assets/img/brand-mark.png` — the V/M monogram cropped out of the source logo (bounding box detected by pixel-scanning the source file — the scan is bounded to exclude the wordmark row, located by finding the full-width whitespace gap between the mark and the wordmark — then padded and made transparent), used in the header.
- `site/assets/img/favicon-32.png`, `favicon-16.png`, `apple-touch-icon.png`, `site/favicon.ico` — generated from that same icon crop.
- `site/assets/img/og-image.jpg` — a 1200×630 social card: the brand mark plus the tagline (cropped directly from the source logo for pixel-accurate typography) centered on the page's paper background, with an orange→red gradient base bar.
- **Palette**: not eyeballed. Derived from a full-image pixel-color-cluster scan of `Vital Mpact logo.jpg` (2048×2048), which found the two dominant colorful clusters (the gradient's endpoints) and the dominant dark cluster (the mark's legs / "MPACT" wordmark ink):
  - `--orange`: `rgb(240,88,0)` `#F05800` → `oklch(65.5% 0.201 41)` — gradient top stop
  - `--red`: `rgb(216,24,0)` `#D81800` → `oklch(56.1% 0.221 30.6)` — gradient bottom stop
  - `--ink`: `rgb(13,13,13)` `#0D0D0D` → `oklch(15.9% 0 90)`
  All three are reproducible by re-running a pixel-cluster scan against `site/assets/img/vital-mpact-logo-source.jpg` if the palette ever needs to be re-derived. Because the logo's mark is itself a gradient (not a flat ink color), the site's primary accent is `--brand-gradient: linear-gradient(135deg, var(--orange), var(--red))`, applied literally across the UI (gradient text, tile borders, CTA fills, hover states) rather than reduced to one flat swatch.
- **Typography**: no font file shipped with the brand payload, so the wordmark's letterforms were matched visually — bold weight, geometric construction, pointed apex on "A", square terminals — to **Poppins** (800/900) for display type, paired with **Figtree** (400–700) for body/UI text — chosen deliberately over Inter/DM Sans/Plus Jakarta Sans, the reflex picks for "clean geometric sans," to avoid the same handful of fonts appearing on every site. Both loaded from Google Fonts.

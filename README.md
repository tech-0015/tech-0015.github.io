# Tyler Mack Gregory — portfolio site

A single-page portfolio built from `Tyler_Mack_Gregory.pdf`. Plain HTML, CSS and
JavaScript: no build step, no framework, no npm install. Open `index.html` and it works.

## Before you deploy — set your real URL

The SEO tags, canonical link, sitemap and JSON-LD currently point at a placeholder
(`example.github.io`). Fix all of them in one command:

```bash
./set-site-url.sh https://yourusername.github.io
```

Nothing else needs editing to go live.

## Deploy to GitHub Pages

```bash
git init
git add .
git commit -m "Portfolio site"
git branch -M main
git remote add origin https://github.com/YOURUSERNAME/YOURUSERNAME.github.io.git
git push -u origin main
```

Then in the repository: **Settings → Pages → Source: Deploy from a branch → `main` / `root`**.
The site is live at `https://YOURUSERNAME.github.io` within a minute or two.

For a project repo (not `username.github.io`) the site lives at
`https://YOURUSERNAME.github.io/REPO/`. Pass that full URL to `set-site-url.sh`
and change the asset paths in `index.html` from `assets/...` to `/REPO/assets/...`,
or add `<base href="/REPO/">` in `<head>`.

## Preview locally

```bash
python3 -m http.server 8777
# open http://127.0.0.1:8777
```

## Files

```
index.html              the whole page: content, SEO tags, JSON-LD
assets/styles.css       all styling, design tokens at the top under :root
assets/main.js          scroll reveal, mobile menu, nav highlighting
assets/fonts/           Inter + Space Grotesk, self-hosted (SIL Open Font License)
404.html                styled not-found page (GitHub Pages serves this automatically)
assets/icon-32.png      PNG favicon fallback for older browsers
assets/portrait.jpg     headshot (JPEG fallback)
assets/portrait.webp    headshot (WebP, served first)
assets/favicon.svg      "TG" monogram
assets/icon-192.png     PWA / Apple touch icon
assets/icon-512.png     PWA icon
assets/og-image.png     1200x630 link preview card
manifest.webmanifest    PWA metadata
robots.txt              allows all crawlers, points at the sitemap
sitemap.xml             single-page sitemap
Tyler_Mack_Gregory.pdf  résumé, linked from the hero and contact section
set-site-url.sh         replaces the placeholder URL everywhere
```

## Editing

**Colors, spacing, fonts** — `:root` at the top of `assets/styles.css`. The accent is
`--accent` (teal); change that one value to re-skin the whole site.

**Content** — all in `index.html`, in plain HTML. Sections are marked with comment
banners (`<!-- ====== WORK ====== -->`).

**AI training and evaluation section** — `#ai-work`. The status line names Handshake,
the one platform actually joined. The other platforms discussed are deliberately not
named or badged, because logos imply a working relationship that does not exist yet;
the capability list is what lets recruiters from those platforms find the page instead.

**Open source section** — holds the two public repositories from github.com/tech-0015
(`forge` and `tallyard`). To add another, duplicate an `<article class="card">` inside
`#projects`.

**Adding metrics** — the résumé has no numbers in it, so the Work outcomes are written
qualitatively. Wherever a figure would be strongest there is an HTML comment marking the
spot. Numbers are the single biggest improvement still available to this page: response times
before and after, record volumes, team size, release frequency, incident counts.

## Notes on how it is built

- Content ships as real HTML, so crawlers and link previewers see the full page on first
  request with no JavaScript execution required.
- Scroll animations are applied only when JavaScript is available (`.js` class set before
  paint) and a 2-second failsafe reveals everything if `main.js` fails to load, so a
  script error can never leave the page blank.
- `prefers-reduced-motion` disables all animation.
- A print stylesheet drops the navigation and contact band and switches to black on white.
- Every text colour meets WCAG AA contrast (4.5:1 or better) on each background it is used on.
- The active section is marked with `aria-current` as well as colour, so it is not conveyed
  by colour alone.
- Fonts are self-hosted, so no requests go to Google and there is no layout shift.
- The portrait ships as WebP with a JPEG fallback, preloaded because it is above the fold,
  and with explicit `width`/`height` so it reserves space and does not shift the layout.

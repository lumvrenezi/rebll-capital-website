# REBLL Capital Website Repository Audit

**Audit date:** 2026-12-24
**Scope:** Repository files, page and asset references, source-level behavior, and browser rendering of the Dutch and English pages. This report is the only repository change in this audit.

**Status:** This is a historical snapshot from before the public-site redesign. Its
references to the former `leden.html` and `portal.js` describe the audited state;
those files have since been removed. The unconnected schema draft is now retained
under `docs/private-portal/` with an explicit warning against using it with real
data before its access policies are redesigned.

## Executive summary

The public site is a small static, two-language website with a consistent editorial layout and a functioning responsive navigation toggle. The main risks are that a public members-login page exists despite the stated exclusion, the login and 404 pages reference files that are not in the repository, and the homepage hero image is used both as its background and as a foreground image even though it already contains the logo and city composition. That duplication visibly obscures the hero at desktop and mobile sizes.

The core palette includes the approved navy, gold, ivory and white, but the darker `#101B27` is used as the dominant background and font fallbacks introduce Arial and Georgia despite the Lato-only direction. Several large image assets are not referenced, and all PNGs are approximately 1.7–2.1 MB. The standalone pages and root-level SQL/README also indicate an unfinished private-portal concept that conflicts with the public-site requirements.

## Repository structure

```text
404.html                  Dutch not-found page
README.md                 Static-site and deployment notes
architecture.png          Used in the about section
boardroom.png              Used in the approach section
city-architecture.png      No current page/style reference
city-dusk.png              No current page/style reference
city-night.png             No current page/style reference
city-waterfront.png        Used as the vision-section background
corporate-city.png         No current page/style reference
en.html                    English public page
favicon.svg                Used by index.html and en.html
hero-city.png              No current page/style reference
hero-rebll.png             Used as hero background and foreground image
index.html                 Dutch public page
leden.html                 Publicly addressable Dutch login placeholder
portal.js                  Login-placeholder interaction script
schema.sql                 Starter schema for a private members portal
site.js                    Shared navigation and copyright-year script
style.css                  Shared public-site styles
```

There is no `docs/` directory yet; this audit report adds it. No package manifest, build/test configuration, deployment/hosting configuration, or repository GitHub workflow/template was present in the inspected tree. The README describes a Cloudflare Pages deployment, but the repository itself does not establish or verify the deployed hosting configuration.

## Pages, navigation, and dependencies

| Page | Language / purpose | Navigation and dependencies |
|---|---|---|
| `index.html` | Dutch public one-page site | Header links to `#about`, `#vision`, `#approach`, and `en.html`; hero links to sections; footer links to `#home`. Loads `style.css`, `site.js`, `favicon.svg`, and `hero-rebll.png`, `architecture.png`, `boardroom.png`. |
| `en.html` | English public one-page site | Same section/footer structure; language link returns to `index.html`. Loads the same CSS, JS, icon and three content images as the Dutch page. |
| `leden.html` | Dutch standalone members-login placeholder | Not linked from the public header/footer, but directly accessible by URL. Links back to `index.html`; references missing `assets/style.css` and `assets/portal.js`. Contains email/password fields and a nonfunctional “Inloggen” button. |
| `404.html` | Dutch not-found page | Links to `index.html`; references missing `assets/style.css`. Its CSS classes also belong to the old login layout, not the current public-site stylesheet. |

The public pages share a single header and footer pattern. The header has a home brand link, three in-page section links and a language switch; below 900 px it is replaced by a menu button. The footer has a home link, tagline, copyright year and back-to-top link. There is no public contact page, contact form, contact email, or dedicated investor-portal page. No individual member names appear in the public-page copy inspected. The SQL schema does define a `full_name` field for private member records.

The site copy uses “vereniging” / “association,” references shared contributions and decisions, and repeats “Five minds. One vision.” The latter directly implies a specific group size, so the amount and explicitness of association references should be confirmed against the “subtle references” requirement.

### Broken local dependencies

| Source | Reference | Finding |
|---|---|---|
| `leden.html` | `assets/style.css` | Missing. The current stylesheet is root-level `style.css`. |
| `leden.html` | `assets/portal.js` | Missing. `portal.js` is root-level. |
| `404.html` | `assets/style.css` | Missing. The not-found page renders without its intended styles. |
| `portal.js` | `../supabase/schema.sql` (documented in its comment) | No `supabase/` directory exists; the starter SQL file is root-level `schema.sql`. |
| `leden.html` | README/configuration instructions | Its visible message directs users to README/Supabase setup, while the repository README says there is no member login and the expected Supabase path is absent. |

The root public pages’ local stylesheet, script, icon, image and section-link references resolve to files/elements in the repository. The CSS image references (`hero-rebll.png`, `city-waterfront.png`) also resolve. The independent broken-page dependencies above are not missing image assets.

## Visual design and responsive behavior

### Brand alignment

- `style.css` defines the approved `--navy: #162639`, `--gold: #C7A45D`, `--ivory: #F7F5F0` and `--white: #fff`.
- `--ink: #101B27` is used for the hero, header, vision section and footer, and is also used in both pages’ theme-color metadata. This differs from the approved Midnight Navy and makes a non-approved dark tone a major part of the visual system.
- Additional slate, mist and champagne colors are defined; confirm whether these are approved supporting colors.
- Lato is requested from Google Fonts, but the CSS falls back to Arial. The monogram uses Georgia/Times New Roman. Both are departures from a strict “Lato only” requirement.
- The English page lacks the Dutch page’s `og:description` metadata. Both use a relative `og:image` reference; social-preview behavior should be checked on the actual host.

### Image findings

| Asset | Dimensions | Current role / assessment |
|---|---:|---|
| `hero-rebll.png` | 1670 × 941 | Contains a city scene and the REBLL logo already. Used as both the full hero background and a foreground `<img>`, creating an obvious nested/duplicated composition that overlaps the hero copy. |
| `hero-city.png` | 1671 × 941 | Unreferenced. Also contains a REBLL logo over a city scene, so it is not a clean background replacement for the current hero composition. |
| `architecture.png` | 1448 × 1086 | About-section feature image; composition is suitable, but `object-fit: cover` crops the portrait-ish 4:3 source into a wide fixed-height banner. |
| `boardroom.png` | 1448 × 1086 | Approach-section image; relevant to the section, with substantial vertical cropping into its wide banner container. |
| `city-waterfront.png` | 1672 × 941 | Vision-section background; visually consistent with the dark/gold palette, though its generic waterfront skyline is not identifiable as Antwerp. |
| `city-architecture.png` | 1448 × 1086 | Unreferenced candidate asset. |
| `city-dusk.png` | 1672 × 941 | Unreferenced candidate asset. |
| `city-night.png` | 1672 × 941 | Unreferenced candidate asset. |
| `corporate-city.png` | 1672 × 941 | Unreferenced candidate asset. |

All nine PNG files were present and visually inspected. The three `<img>` sources used by each public page loaded in the local browser; no referenced public-page image path was broken. The five assets marked unreferenced have no use in the current HTML or CSS and may be leftovers or future alternatives; verify intent before removing them. Each PNG is about 1.7–2.1 MB (roughly 17 MB combined), with no smaller responsive variants. The public `<img>` elements do not declare intrinsic `width`/`height`, `srcset` or `sizes`; content images are not lazy-loaded.

### Browser observations

The pages were served locally and inspected at 1440 × 900 (desktop), 768 × 1024 (tablet) and 390 × 844 (mobile). At these viewports the public page had no horizontal document overflow. The responsive navigation was hidden at tablet/mobile widths and its open/close state and `aria-expanded` value changed when activated. This is a limited browser review, not device/browser compatibility certification.

The desktop and mobile screenshots both show the hero’s embedded-logo image overlaid on the same image used as the background. On mobile this makes the logo and city elements collide with the hero copy and crop at the edges. This is the most visible design defect observed. The editorial sections and content images otherwise form a consistent premium dark/gold/ivory direction; image focal points and text overlays still need review after the hero composition is corrected.

The audit browser could not resolve `fonts.googleapis.com` (`ERR_NAME_NOT_RESOLVED`). The page therefore rendered with its CSS fallback in this environment, so actual Lato typography and production font delivery were not confirmed. This is an observed network limitation, not proof that the production site cannot load the font.

## Functional and technical findings

### High priority

1. **Public login placeholder conflicts with the stated public-site requirements.** `leden.html` is a direct public route and renders email/password fields, even though no portal is linked from the public navigation and the button does not authenticate. This is not a functional login, but it is still a public members-login page. No investor portal implementation was found.
2. **The members page and 404 page have broken styles/scripts.** Their `assets/...` references do not match the root-level files. The 404 document also places metadata/title outside a conventional `<head>` and its referenced login-page classes are not defined in the current stylesheet.
3. **The hero composition is visibly duplicated.** Separate the clean hero background from a transparent/separate logo asset, or otherwise use only one source of branding in the hero.

### Medium priority

4. **Mobile-menu accessible name becomes stale.** `site.js` updates the button’s `aria-label` when opening/closing by button, but closing through Escape or a navigation link resets `aria-expanded` without restoring the label. This was reproduced in the browser: after Escape the menu was closed and `aria-expanded="false"`, while the label still said “Navigatie sluiten.”
5. **Brand tokens and typography do not fully follow the approved specification.** Confirm the darker `#101B27`, supporting colors and non-Lato fallbacks or align them to the approved tokens/type system.
6. **Large, unresponsive image payloads.** The current PNGs are heavy for mobile and lack responsive alternatives. Optimize and generate appropriately sized modern formats; provide explicit image dimensions and lazy-load below-the-fold content images.
7. **Several image files have no current references.** `hero-city.png`, `city-architecture.png`, `city-dusk.png`, `city-night.png` and `corporate-city.png`. Their status is unclear; treat them as unused candidates until their ownership/purpose is confirmed.
8. **Portal setup artifacts are inconsistent.** `README.md`, `portal.js`, `leden.html` and root `schema.sql` describe incompatible paths and goals. The README explicitly says no login/portal, but the route and schema are present. The schema enables RLS, but its select policies allow any authenticated user to read all member profiles, contributions and meeting records. This is not evidence of public unauthenticated access; it does mean the schema must not be connected to real records without confirming the intended member/role access model.
9. **English search/social metadata is incomplete.** `en.html` has no Open Graph description. Neither public page declares `hreflang` alternates or a canonical URL. Confirm hosting URLs and SEO requirements before adding absolute metadata.

### Low priority / maintainability

10. The entire visual stylesheet is compressed into one very long line, making review and safe maintenance difficult.
11. The README file inventory is incomplete relative to the repository and claims there is no login/portal while `leden.html` and `schema.sql` exist. Its instructions to upload the entire package and deploy to `main` should be reconciled with the actual publishing process.
12. There is no repository-defined build, automated test, link-check, formatting, image optimization, or deployment validation command. Static HTML/CSS/JS have no package/dependency manifest.

## Recommended improvements

- Enforce the public-surface rule first: remove the public login route or ensure the actual host cannot serve it, and decide whether the unused portal schema/scripts should remain in this public-site repository. Do not represent the placeholder as a secured login.
- Fix all missing paths on retained pages and make the 404 page use the current design and a valid not-found document structure; verify the hosting platform returns an actual 404 status for it.
- Correct the hero art composition with separate background/brand assets and review focal points at mobile, tablet and desktop breakpoints.
- Align the dominant background, theme-color metadata and typography with the approved palette and Lato-only requirement. Decide whether Lato should remain remotely hosted or be served locally, taking font licensing and privacy/network requirements into account.
- Optimize image payloads, use responsive variants and intrinsic dimensions, lazy-load below-the-fold images, and confirm image rights/provenance and intended location impression.
- Fix mobile-menu accessible-name state for every close path; then perform an accessibility review including keyboard navigation, focus visibility, contrast, screen-reader names and reduced-motion behavior.
- Reconcile association/investment wording and legal disclaimer with approved public messaging; preserve Dutch/English parity and add consistent social/language metadata as appropriate.
- Establish lightweight static checks for local links/assets, HTML validity, language-page parity, image budgets and responsive smoke checks.

## Phased implementation plan

1. **Confirm scope and content (blocking decisions):** approve exact public routes; decide whether the members-login/portal artifacts belong in this repository; confirm association wording, “Five minds” tagline, investment-related claims and disclaimer.
2. **Remove public-surface mismatch:** eliminate or make inaccessible any unapproved login route; resolve the 404/login broken dependencies; reconcile README and SQL placement/purpose. If a private portal is desired later, treat it as a separate authenticated project with reviewed access policies.
3. **Restore approved visual system:** correct the hero image composition; align dominant navy, typography and theme metadata to the brand guide; review images and crops across all target sizes.
4. **Improve delivery and accessibility:** optimize/resize images; repair all menu label states; check focus, contrast, semantic HTML and reduced-motion behavior.
5. **Add quality gates and release verification:** add static link/asset, HTML and responsive checks; verify actual 404 behavior, language switching, social previews and hosting behavior before release.

## Risks and items requiring confirmation

- **Portal/data risk:** Is the members portal intentionally out of scope? If not, who should access member names, contributions and meeting records, and under what roles? Current SQL policies permit broad reads by any authenticated account.
- **Privacy and font delivery:** Is a third-party Google Fonts request acceptable for privacy, reliability and operational policy, or should approved Lato files be hosted locally?
- **Content/legal risk:** Confirm approved association description, “Five minds. One vision.”, descriptions of contributions/decisions, and whether the disclaimer has been reviewed for the intended activity/jurisdiction.
- **Brand/image risk:** Confirm if `#101B27` and the supporting colors are allowed; confirm image provenance/licenses and whether generic skyline/interior scenes are suitable for an Antwerp-based organization.
- **Hosting risk:** Confirm the actual production host, route behavior, base path and custom-404 configuration. Repository files alone do not prove deployed behavior or production status.
- **Asset cleanup risk:** The five unreferenced PNGs may be retained source candidates; do not delete them without owner confirmation.

## Verification performed and limits

- Inspected all tracked root website/source files, README, SQL, SVG and PNG assets; enumerated local HTML/CSS references and checked their on-disk targets.
- Served the repository locally and visually inspected both public language pages and the standalone login/404 pages by URL. Checked desktop/tablet/mobile layouts, image loading, horizontal overflow, responsive menu open/close, and the Escape-key label state.
- The main pages’ referenced content images loaded locally. The login/404 stylesheet/script references did not resolve on disk. The browser reported the Google Fonts request failure described above.
- No production URL, hosting configuration, database, authenticated portal, screen reader, physical device, cross-browser matrix, Lighthouse/performance score, HTML validator, or automated test suite was exercised. No claim is made that those were tested.
- No website files were changed as part of the audit; this report is the sole intended file change.

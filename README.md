# REBLL Capital website

## Files
- `index.html` — Dutch public website
- `en.html` — English public website
- `style.css` and `site-enhancements.css` — shared responsive styles
- `site.js` — accessible mobile navigation and dynamic copyright year
- `404.html` — styled Dutch not-found page
- `hero-rebll.png`, `architecture.png`, `boardroom.png`, `city-waterfront.png`, `city-dusk.png` — public visual assets
- `favicon.svg` — browser icon
- `docs/private-portal/` — retained, unconnected private-portal schema draft and access-policy warning

## Design and content
- Midnight Navy `#162639`, Signature Gold `#C7A45D`, Warm Ivory `#F7F5F0`, White `#FFFFFF`, Slate Grey `#536273`, and Mist Grey `#E8EDF1`.
- Lato is preferred, followed by Inter and Arial/system sans-serif fallbacks.
- Premium editorial layout, one hero artwork composition, responsive navigation, keyboard support, visible focus, and reduced-motion support.
- No public contact page, member login, portal, dashboard, member names, or personal/financial data.
- Public copy is informational; no return promise or individual investment advice.

## Important deployment note
Keep the public website files and images at the repository root. The pages reference the shared styles, script, and images by local relative paths. Do not publish `docs/private-portal/schema.sql` as a database deployment or connect it to real data; it is an incomplete starter with broad authenticated read policies.

The intended public URLs are `https://rebll.eu/` and `https://rebll.eu/en.html`. Confirm the configured hosting domain and not-found handling before release. Review changes in a pull request before merging into the configured production branch.

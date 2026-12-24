# REBLL Capital — production website package

## Files
- `index.html` — Dutch public website
- `en.html` — English public website
- `style.css` — complete responsive visual system; both HTML pages load this exact root-level path
- `site.js` — mobile navigation and dynamic copyright year
- `hero-rebll.png`, `architecture.png`, `boardroom.png`, `city-waterfront.png`, `city-night.png`, `city-architecture.png` — visual assets
- `favicon.svg` — browser icon

## Design and content
- Midnight Navy `#162639`, Signature Gold `#C7A45D`, Warm Ivory `#F7F5F0`, Deep Ink `#101B27`.
- Lato is the sole website typeface; Georgia is used only inside the small monogram symbol as a fallback visual detail.
- Premium editorial layout, cinematic branded hero, restrained motion, responsive navigation and reduced-motion support.
- No named members, contact page, email address, member login, portal, dashboard, or personal/financial data.
- Public copy is informational; no return promise or individual investment advice.

## Important deployment note
Keep the files in the repository root exactly as supplied. The HTML references `style.css`, `site.js` and image files by root-relative names. Do not upload only the HTML files and do not move CSS or images into a subfolder unless all paths are changed too.

For GitHub: upload/replace all files in this package at the repository root, including the image files and `favicon.svg`, then commit to the branch configured as the Cloudflare Pages production branch (normally `main`). Do not delete the whole repository or edit DNS. After Cloudflare finishes deployment, check both `https://rebll.eu/` and `https://rebll.eu/en.html`.

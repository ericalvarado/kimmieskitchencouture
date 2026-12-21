# Kimmie's Kitchen Couture

Website for Kimmie's Kitchen Couture — private dinners, holiday feasts, meal prep and event catering on Long Island (Nassau & Suffolk only).

Static site, hosted on Hostinger (auto-deployed from this repo's `main` branch).

## Pages

| File | Status |
|---|---|
| `menus.html` | Sample menus — full course descriptions; add menus in the MENUS list |
| `gallery.html` | Dish gallery — filter, search, full-size viewer |
| `index.html` | Homepage — services, featured dishes, sample menu, how it works |
| `quote.html` | Quote request form — Web3Forms email to Kimmie, hCaptcha, Long Island ZIP check. Needs the access key pasted in (search YOUR_WEB3FORMS_ACCESS_KEY) |

## Editing the dish gallery

- Dish names, notes and categories live in the `DISHES` list near the bottom of `gallery.html`.
- Photos: full size in `images/dishes/`, grid thumbnails in `images/dishes/thumbs/` (same file name in both).
- To add a dish: add `name.webp` to both folders, then add a line to `DISHES`.
- Original phone photos stay in Google Drive; only web-sized copies (≈1600px WebP) go in this repo.

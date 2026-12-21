# Kimmie's Kitchen Couture

Website for Kimmie's Kitchen Couture — private dinners, holiday feasts, meal prep and event catering on Long Island (Nassau & Suffolk only).

Static site, hosted on Hostinger (auto-deployed from this repo's `main` branch).

## Pages

| File | Status |
|---|---|
| `gallery.html` | Dish gallery — filter, search, full-size viewer |
| `index.html` | Homepage — services, featured dishes, sample menu, how it works |
| `quote.html` | Quote request form (emails Kimmie, human check, Long Island ZIP check) — to do |

## Editing the dish gallery

- Dish names, notes and categories live in the `DISHES` list near the bottom of `gallery.html`.
- Photos: full size in `images/dishes/`, grid thumbnails in `images/dishes/thumbs/` (same file name in both).
- To add a dish: add `name.webp` to both folders, then add a line to `DISHES`.
- Original phone photos stay in Google Drive; only web-sized copies (≈1600px WebP) go in this repo.

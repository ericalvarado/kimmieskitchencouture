# Kimmie's Kitchen Couture

Website for Kimmie's Kitchen Couture — private dinners, holiday feasts, meal prep and event catering on Long Island (Nassau & Suffolk only).

Static site, hosted on Hostinger (auto-deployed from this repo's `main` branch).

## Pages

| File | Status |
|---|---|
| `menus.html` | Sample menus — full course descriptions; add menus in the MENUS list |
| `gallery.html` | Dish gallery — filter, search, full-size viewer |
| `index.html` | Homepage — services, featured dishes, sample menu, how it works |
| `contact.html` | Get in touch form (Web3Forms email to Kimmie + hCaptcha). Needs the access key pasted in (search YOUR_WEB3FORMS_ACCESS_KEY). `quote.html` now redirects here |

## Admin page (`admin.html`)

Sign in to manage categories (add, rename, reorder, delete), edit dishes (replace / rotate / crop photos to the site's 4:5 frame, title, subtitle, category, add, delete, reorder), pick one of 6 font combinations and 3 color palettes, and change the recovery email or password.

Backed by Supabase (free tier). One-time setup:
1. Create a Supabase project.
2. Authentication → Users → Add user → `ericalvarado@gmail.com`, set a password, tick **Auto Confirm User**.
3. SQL Editor → paste `supabase/setup.sql` → Run (tables, security rules, photo storage, the 42 starting dishes).
4. Authentication → Sign In / Providers → turn **off** "Allow new users to sign up".
5. Authentication → URL Configuration → Site URL `https://ericalvarado.github.io/kimmieskitchencouture/` and add `https://ericalvarado.github.io/kimmieskitchencouture/admin.html` as a Redirect URL (add the Hostinger domain later too).
6. Paste the project URL and the publishable/anon key into `config.js`.

Until `config.js` is filled in, the site uses the built-in dish list and `admin.html#demo` shows a read-only preview.

## Editing the dish gallery (without the admin)

- Dish names, notes and categories live in the `DISHES` list near the bottom of `gallery.html`.
- Photos: full size in `images/dishes/`, grid thumbnails in `images/dishes/thumbs/` (same file name in both).
- To add a dish: add `name.webp` to both folders, then add a line to `DISHES`.
- Original phone photos stay in Google Drive; only web-sized copies (≈1600px WebP) go in this repo.

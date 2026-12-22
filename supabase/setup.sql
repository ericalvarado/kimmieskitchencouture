-- Kimmie's Kitchen Couture: Supabase setup
-- BEFORE running this: Authentication -> Users -> Add user -> ericalvarado@gmail.com (tick "Auto Confirm User").
-- Then paste this whole file into SQL Editor -> New query -> Run. Safe to run again.

-- 1. Admins: only accounts listed here can change anything
create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.admins enable row level security;
drop policy if exists "admins read self" on public.admins;
create policy "admins read self" on public.admins for select to authenticated using (user_id = auth.uid());

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;

insert into public.admins (user_id)
select id from auth.users where email = 'ericalvarado@gmail.com'
on conflict do nothing;

-- 2. Dishes shown in the gallery
create table if not exists public.dishes (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  note text not null default '',
  category text not null default 'Mains',
  image text not null,
  thumb text not null,
  sort integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.dishes enable row level security;
drop policy if exists "anyone can read dishes" on public.dishes;
create policy "anyone can read dishes" on public.dishes for select to anon, authenticated using (true);
drop policy if exists "admins manage dishes" on public.dishes;
create policy "admins manage dishes" on public.dishes for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- 3. Site look: font combination and color palette
create table if not exists public.settings (
  id integer primary key default 1 check (id = 1),
  font text not null default 'boho-classic',
  palette text not null default 'terracotta',
  updated_at timestamptz not null default now()
);
alter table public.settings enable row level security;
drop policy if exists "anyone can read settings" on public.settings;
create policy "anyone can read settings" on public.settings for select to anon, authenticated using (true);
drop policy if exists "admins change settings" on public.settings;
create policy "admins change settings" on public.settings for all to authenticated using (public.is_admin()) with check (public.is_admin());
insert into public.settings (id) values (1) on conflict do nothing;

-- 4. Photo storage (public to view, admins to upload/replace/delete)
insert into storage.buckets (id, name, public) values ('dish-photos', 'dish-photos', true)
on conflict (id) do update set public = true;
drop policy if exists "admins upload dish photos" on storage.objects;
create policy "admins upload dish photos" on storage.objects for insert to authenticated with check (bucket_id = 'dish-photos' and public.is_admin());
drop policy if exists "admins update dish photos" on storage.objects;
create policy "admins update dish photos" on storage.objects for update to authenticated using (bucket_id = 'dish-photos' and public.is_admin());
drop policy if exists "admins delete dish photos" on storage.objects;
create policy "admins delete dish photos" on storage.objects for delete to authenticated using (bucket_id = 'dish-photos' and public.is_admin());

-- 5. Starting dishes (only added if the table is empty)
insert into public.dishes (name, note, category, image, thumb, sort)
select * from (values
  ('German Chocolate Cake', 'Toasted pecan-coconut custard frosting', 'Desserts', 'images/dishes/german-chocolate-cake.webp', 'images/dishes/thumbs/german-chocolate-cake.webp', 0),
  ('Shepherd''s Pie', 'Crispy onions, Gruyère, fresh herbs', 'Comfort Classics', 'images/dishes/shepherds-pie.webp', 'images/dishes/thumbs/shepherds-pie.webp', 10),
  ('Strawberry & White Chocolate Cheesecake', 'Chocolate-dipped berries on top', 'Desserts', 'images/dishes/strawberry-white-chocolate-cheesecake.webp', 'images/dishes/thumbs/strawberry-white-chocolate-cheesecake.webp', 20),
  ('Rosemary Lamb Chops', 'Pan-basted with garlic and rosemary', 'Mains', 'images/dishes/rosemary-lamb-chops.webp', 'images/dishes/thumbs/rosemary-lamb-chops.webp', 30),
  ('Sunday Roast Plate', 'Roast beef, glazed carrots, green beans, mash', 'Comfort Classics', 'images/dishes/sunday-roast-plate.webp', 'images/dishes/thumbs/sunday-roast-plate.webp', 40),
  ('Tomato & Herb Quiche', 'Baked in pairs for a crowd', 'Gatherings', 'images/dishes/tomato-quiche.webp', 'images/dishes/thumbs/tomato-quiche.webp', 50),
  ('Black Forest Cherry Torte', 'Dark chocolate and cherries', 'Desserts', 'images/dishes/black-forest-cherry-torte.webp', 'images/dishes/thumbs/black-forest-cherry-torte.webp', 60),
  ('Margherita Pizza', 'Fresh mozzarella, basil, homemade dough', 'Pizza & Pasta', 'images/dishes/margherita-pizza.webp', 'images/dishes/thumbs/margherita-pizza.webp', 70),
  ('Stuffed Artichokes', 'Herbed breadcrumb stuffing and Parmesan', 'Comfort Classics', 'images/dishes/stuffed-artichokes.webp', 'images/dishes/thumbs/stuffed-artichokes.webp', 80),
  ('Shrimp Scampi Linguine', 'Garlic butter, toasted breadcrumbs', 'Seafood', 'images/dishes/shrimp-scampi-linguine.webp', 'images/dishes/thumbs/shrimp-scampi-linguine.webp', 90),
  ('Lemon Blueberry Bundt', 'Lemon glaze and fresh blueberries', 'Desserts', 'images/dishes/lemon-blueberry-bundt.webp', 'images/dishes/thumbs/lemon-blueberry-bundt.webp', 100),
  ('Pan-Seared Lamb Chops', 'Bone-in, butter-basted', 'Mains', 'images/dishes/pan-seared-lamb-chops.webp', 'images/dishes/thumbs/pan-seared-lamb-chops.webp', 110),
  ('Stuffed Cabbage Rolls', 'Slow-baked, old-world style', 'Comfort Classics', 'images/dishes/stuffed-cabbage-rolls.webp', 'images/dishes/thumbs/stuffed-cabbage-rolls.webp', 120),
  ('Beef Stew over Egg Noodles', 'Tender beef, carrots, green beans', 'Comfort Classics', 'images/dishes/beef-stew-egg-noodles.webp', 'images/dishes/thumbs/beef-stew-egg-noodles.webp', 130),
  ('Chocolate Cream Pie', 'Cookie crust, chocolate shavings', 'Desserts', 'images/dishes/chocolate-cream-pie.webp', 'images/dishes/thumbs/chocolate-cream-pie.webp', 140),
  ('White Clam Pizza', 'Clams, garlic, parsley and Parmesan', 'Pizza & Pasta', 'images/dishes/white-clam-pizza.webp', 'images/dishes/thumbs/white-clam-pizza.webp', 150),
  ('Herb-Crusted Beef Roast', 'Garlic-herb crust, roasted whole', 'Mains', 'images/dishes/herb-crusted-beef-roast.webp', 'images/dishes/thumbs/herb-crusted-beef-roast.webp', 160),
  ('Blue Claw Crabs', 'Long Island blue claws, cooked to order', 'Seafood', 'images/dishes/blue-claw-crabs.webp', 'images/dishes/thumbs/blue-claw-crabs.webp', 170),
  ('Braised Chicken with Tomato & Corn', 'Bright broth, cilantro finish', 'Mains', 'images/dishes/braised-chicken-tomato-corn.webp', 'images/dishes/thumbs/braised-chicken-tomato-corn.webp', 180),
  ('Strawberry Shortcake Cake', 'Fresh berries and whipped cream', 'Desserts', 'images/dishes/strawberry-shortcake-cake.webp', 'images/dishes/thumbs/strawberry-shortcake-cake.webp', 190),
  ('Chocolate Cupcakes', 'White chocolate shards, cookie crumble', 'Desserts', 'images/dishes/chocolate-cupcakes.webp', 'images/dishes/thumbs/chocolate-cupcakes.webp', 200),
  ('Grandma Pizza with Ricotta & Pesto', 'Sheet-pan crust, dollops of ricotta', 'Pizza & Pasta', 'images/dishes/grandma-pizza-ricotta-pesto.webp', 'images/dishes/thumbs/grandma-pizza-ricotta-pesto.webp', 210),
  ('Shrimp Ceviche', 'Tomato, onion, cilantro, lime', 'Seafood', 'images/dishes/shrimp-ceviche.webp', 'images/dishes/thumbs/shrimp-ceviche.webp', 220),
  ('Fiesta Layer Dip', 'Party tray with jalapeño and olives', 'Gatherings', 'images/dishes/fiesta-layer-dip.webp', 'images/dishes/thumbs/fiesta-layer-dip.webp', 230),
  ('Eggplant Parmesan Stacks', 'Fresh mozzarella and basil', 'Mains', 'images/dishes/eggplant-parmesan-stacks.webp', 'images/dishes/thumbs/eggplant-parmesan-stacks.webp', 240),
  ('Pan-Roasted Chicken Thighs', 'Golden, crisp skin', 'Mains', 'images/dishes/pan-roasted-chicken-thighs.webp', 'images/dishes/thumbs/pan-roasted-chicken-thighs.webp', 250),
  ('Baked Cod with Lemon & Zucchini', 'Light, buttery and bright', 'Seafood', 'images/dishes/baked-cod-lemon.webp', 'images/dishes/thumbs/baked-cod-lemon.webp', 260),
  ('Spaghetti with Asparagus, Garlic & White Wine', 'Light white wine and garlic sauce', 'Pizza & Pasta', 'images/dishes/spaghetti-asparagus-white-wine.webp', 'images/dishes/thumbs/spaghetti-asparagus-white-wine.webp', 270),
  ('Chocolate Almond Cake', 'Toasted almonds and cherries', 'Desserts', 'images/dishes/chocolate-almond-cake.webp', 'images/dishes/thumbs/chocolate-almond-cake.webp', 280),
  ('Garlic Green Beans', 'Simple, crisp-tender', 'Sides', 'images/dishes/garlic-green-beans.webp', 'images/dishes/thumbs/garlic-green-beans.webp', 290),
  ('Bacon-Topped Cabbage Bake', 'Layered in tomato sauce', 'Comfort Classics', 'images/dishes/bacon-topped-cabbage-bake.webp', 'images/dishes/thumbs/bacon-topped-cabbage-bake.webp', 300),
  ('Sesame Party Sliders', 'Baked pull-apart sandwiches', 'Gatherings', 'images/dishes/sesame-party-sliders.webp', 'images/dishes/thumbs/sesame-party-sliders.webp', 310),
  ('Herbed Meatballs', 'Pan-browned, made by the dozen', 'Mains', 'images/dishes/herbed-meatballs.webp', 'images/dishes/thumbs/herbed-meatballs.webp', 320),
  ('Baby Back Ribs', 'Glazed and oven-roasted until tender', 'Mains', 'images/dishes/baby-back-ribs.webp', 'images/dishes/thumbs/baby-back-ribs.webp', 330),
  ('Bruschetta Chicken', 'Fresh tomato topping', 'Mains', 'images/dishes/bruschetta-chicken.webp', 'images/dishes/thumbs/bruschetta-chicken.webp', 340),
  ('Baked Chicken Cutlets', 'Parmesan and parsley', 'Mains', 'images/dishes/baked-chicken-cutlets.webp', 'images/dishes/thumbs/baked-chicken-cutlets.webp', 350),
  ('Mediterranean Baked Fish', 'Peppers, tomatoes, fresh herbs', 'Seafood', 'images/dishes/mediterranean-baked-fish.webp', 'images/dishes/thumbs/mediterranean-baked-fish.webp', 360),
  ('Eggplant alla Nonna', 'Slow-simmered, the old-fashioned way', 'Comfort Classics', 'images/dishes/eggplant-alla-nonna.webp', 'images/dishes/thumbs/eggplant-alla-nonna.webp', 370),
  ('Oatmeal Chocolate Chunk Cookies', 'Big, chewy, bakery-style', 'Desserts', 'images/dishes/oatmeal-chocolate-chunk-cookies.webp', 'images/dishes/thumbs/oatmeal-chocolate-chunk-cookies.webp', 380),
  ('Sprinkle Sugar Cookies', 'Party-ready and colorful', 'Desserts', 'images/dishes/sprinkle-sugar-cookies.webp', 'images/dishes/thumbs/sprinkle-sugar-cookies.webp', 390),
  ('Chocolate Candy Bark', 'Loaded sheet of treats', 'Desserts', 'images/dishes/chocolate-candy-bark.webp', 'images/dishes/thumbs/chocolate-candy-bark.webp', 400),
  ('Holiday Cookie Gift Bundle', 'Wrapped with rosemary and ribbon', 'Desserts', 'images/dishes/holiday-cookie-gift-bundle.webp', 'images/dishes/thumbs/holiday-cookie-gift-bundle.webp', 410)
) as v(name, note, category, image, thumb, sort)
where not exists (select 1 from public.dishes);

-- 6. Let the website (anon) read, and signed-in admins edit.
--    Newer Supabase projects don't grant table access to the API roles automatically.
grant usage on schema public to anon, authenticated;
grant select on public.dishes, public.settings to anon, authenticated;
grant insert, update, delete on public.dishes, public.settings to authenticated;
grant select on public.admins to authenticated;
grant execute on function public.is_admin() to anon, authenticated;

-- 7. Category list and order (edited on the admin's Categories tab)
alter table public.settings add column if not exists categories jsonb;
update public.settings
set categories = '["Comfort Classics","Mains","Seafood","Pizza & Pasta","Gatherings","Sides","Desserts"]'::jsonb
where id = 1 and categories is null;
update public.dishes set category = 'Gatherings' where category = 'Brunch & Party';

# Crust & Co. Pizzeria

A demo website for a wood-fired pizzeria in Surrey, BC.

Open `index.html` in a browser, or serve the folder with any static web server:

```
npx http-server -p 8080 .
```

## What's inside

- Animated emblem logo, opening splash and video hero
- Photo menu with cart, deals and order tracker
- Realistic build-your-own pizza builder
- "From farm to fire" ingredients, video wall with full-screen player
- Party planner, reviews, opening hours with live open/closed status
- Locations, delivery-zone checker and catering form

## Notes

This is a sample site for a demo. The business, addresses, phone numbers, prices and reviews are made up, and orders are not sent anywhere.

Photos and videos are from [Pexels](https://www.pexels.com) and are free to use under the Pexels licence.

## Database (Supabase)

The cart, the catering form and the reviews can save to a Supabase database. Without it the site runs in demo mode and saves nothing.

1. Create a project at [supabase.com](https://supabase.com).
2. In the project, open **SQL Editor → New query**, paste everything from [`supabase/schema.sql`](supabase/schema.sql) and click **Run**. This creates three tables: `orders`, `catering_requests` and `reviews`.
3. Open **Project Settings → API** and copy the **Project URL** and the **anon / publishable** key.
4. In `index.html`, find `const SUPABASE_URL=''` and `const SUPABASE_KEY=''` near the top of the script and paste them in.

Only ever use the **anon / publishable** key in the website. It is meant to be public; the security rules in `schema.sql` let visitors add orders, catering requests and reviews, and read approved reviews, but never read or change anyone's orders or phone numbers. Never put the **service_role / secret** key in the site.

New orders, catering requests and reviews appear in **Table Editor**. To hide a review, set its `approved` column to `false`.

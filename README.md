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

## Basic or Premium

All settings for a client are in one place, near the top of `index.html`:

```js
window.SITE={plan:'premium',orderUrl:'',phone:'+16045550142'};
```

- `plan: 'premium'` shows everything: the pizza builder, cart with order tracker, video reel, dough clock, scroll story, Surrey map and weather bar.
- `plan: 'basic'` shows only the menu, deals, reviews, hours and locations, postal code check and catering form. The cart is hidden and every **Order** button goes to `orderUrl`, the client's existing ordering system. If `orderUrl` is empty, the buttons call `phone` instead.

Premium parts are marked with `data-premium` in the HTML, so they are easy to find or delete for a client who will never need them.

## Text without JavaScript

The menu, builder options, reviews, hours, locations and map panel are built by JavaScript, but a copy of that HTML is also written into `index.html`. That way search tools, link previews and phones with scripts blocked still see names and prices. If you change `MENU`, the hours or the reviews, update the written copy as well, or simply delete the content inside those elements: JavaScript fills them in again on load.

## Search engines and link previews

The demo has `<meta name="robots" content="noindex, nofollow">` and a `_headers` file (for Cloudflare Pages) so search engines don't list it. Remove both when a client's site goes live. The Open Graph tags use `media/p/og.jpg`; change `og:url` and `og:image` to the client's own domain.

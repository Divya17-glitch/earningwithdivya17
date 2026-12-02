# EarningWithDivya – Mini Catalogue
- `/` public catalogue (no backend needed). `/admin` private tool (separate link, lazy-loaded).
## Run
`npm install` → `npm run dev` → `npm run build`.
## Referral links
Currently none: buttons show disabled "Contact for Enrolment". To activate, paste official links into `.env` (copy `.env.example`): `VITE_BRONZE_REFERRAL_URL` … `VITE_DIAMOND_REFERRAL_URL`, then rebuild. Buttons become "Enrol Now".
## Edit packages
Everything public (prices, counts, hours, courses, highlights, FAQ) is in `src/data.js`. Gold lists 21 courses but says 23, Diamond lists 27 but says 28; add the missing names there if you want them shown.
## Admin (production)
Blank Supabase vars = DEMO mode: /admin is open, nothing saved, not secure. For real use: create a Supabase project, run `schema.sql`, disable public sign-ups, create one admin user, insert its id into `admins`, set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`. Never use the service-role key in the frontend. Commission rates are stored only in the protected `commission_rates` table; in demo mode type them in yourself.
## Deploy
Vercel/Netlify: build `npm run build`, output `dist`, set env vars, add an SPA rewrite of all paths to `/index.html` (needed for /admin). Sales entry is manual; no LeadsGuru sync.
Untested here (no network to install packages).

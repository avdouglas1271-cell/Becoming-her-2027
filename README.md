# Becoming Her — 2027

An installable, responsive personal life dashboard built with React + Vite + Supabase.

## Included
- Private email/password authentication
- Per-user cloud-synced dashboard data with Supabase Row Level Security
- Overview, finances, faith, trading, career/education, motherhood, wellness, travel, home, personal growth, calendar and vision board
- Editable budget categories, transaction log, spending chart, goals, habits, journal entries, classes, assignments and events
- PWA manifest and service worker for installation

## 1. Create the Supabase backend
1. Create a project at https://supabase.com/dashboard.
2. Open SQL Editor and run `supabase-setup.sql`.
3. In Project Settings → API, copy the Project URL and the anon/publishable key.
4. In Supabase Authentication → URL Configuration, add your eventual Vercel URL to Site URL and Redirect URLs.

## 2. Run locally
```bash
npm install
cp .env.example .env
```
Put your Supabase Project URL and anon/publishable key in `.env`, then:
```bash
npm run dev
```
Open the local URL shown by Vite. Create your private account from the sign-up link.

## 3. Deploy to Vercel
1. Push this project to a private GitHub repository.
2. Import the repository at https://vercel.com/new.
3. Add environment variables `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in Vercel project settings.
4. Deploy. Add the deployed URL to Supabase Authentication → URL Configuration.
5. Redeploy if you changed environment variables.

## 4. Install on devices
- iPhone/iPad: open the deployed URL in Safari → Share → Add to Home Screen.
- Mac/Windows: open the deployed URL in Chrome or Edge → use the Install app icon/menu.
Sign in with the same account on each device. Data syncs through Supabase.

## Important
- This package is a working app codebase, not a deployed service. You must create/connect your own Supabase and Vercel projects to activate private cloud login and cross-device sync.
- Keep the Supabase service-role key private; the frontend should only use the anon/publishable key.
- The app currently stores dashboard content in one JSON document per account. Export/backup and richer multi-user collaboration can be added later.
- Birthdays preloaded: Carter — 2022-01-07; Kyrie — 2019-01-15; your birthday — 1998-05-20. These are stored as 2027 calendar events.

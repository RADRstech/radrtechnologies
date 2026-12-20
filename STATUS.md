# Free Republick — Repo Status

_Last updated: 2026-12-03_

## Layout

```
freerepublick/
├── apps/
│   ├── platform/     freerepublick.com (Vite 7 + vite-react-ssg)
│   ├── dashboard/    dashboard.freerepublick.com (Vite 5)
│   ├── royalties/    royalties app (Vite 5)
│   └── admin/        admin console (Vite 5)
├── packages/
│   └── shared/       @freerepublick/shared: config, supabase client, cookie auth storage
└── supabase/         ONE functions/ folder (54) + ONE migrations/ history (285) + config.toml
```

- Backend: **Supabase only** (project `republickdatabase`, ref `loibeklbjklipuxsvqnb`). Firebase config removed.
- Live Supabase project is the source of truth. Pull before editing functions.
- Remote: `republickdatabase-source/freerepublick` (private).

## Done

- [x] Four repos merged into one (npm workspaces), history preserved
- [x] All four apps build from the root
- [x] Firebase config, zips and tracked junk removed
- [x] One root `supabase/`: 54 functions and 285 migrations synced from production
- [x] `@freerepublick/shared`: `config`, `supabase`, `cookieAuthStorage`
- [x] Platform and dashboard use the shared Supabase client
- [x] Dashboard login + refresh verified
- [x] Pushed to GitHub
- [x] `apps/admin/functions/.env` untracked (still in git history)
- [x] Root `.env` + `.env.example`; platform, dashboard and admin read it via `envDir` (identical bundles before and after). Old per-app env files backed up in `~/env-backup`
- [x] Paystack and Flutterwave secrets reset in Supabase

## Security (open)

- The values in `PAYSTACK_SECRET` / `FLUTTERWAVE_SECRET_KEY` in the old `.env` files were the **public** keys (`pk_live_...`, `FLWPUBK-...`). The live bundle only exposed public keys. No payment secret reached the frontend.
- **Test one real payment on each gateway** to confirm the new Supabase secrets are the secret keys.
- A live Paystack secret was pasted into a chat and a shell command. Confirm the old key is revoked at Paystack, and remove the line from `~/.zsh_history`.
- **`RESEND_API_KEY` is in git history** (`apps/admin/functions/.env`). Rotate it in Resend, then `npx supabase secrets set RESEND_API_KEY=...` and delete the old key.
- `VITE_RESEND_API_KEY`, `VITE_SPOTIFY_CLIENT_SECRET`, `VITE_TURNSTILE_SECRET`: not read by any `src/` code, dropped from the root `.env`. Remove them from the hosts' env settings too.
- `SUPABASE_SERVICE_ROLE_KEY` was in `apps/dashboard/.env` (now only in `~/env-backup`). Delete the backup once everything runs.

## Open — after the incident

1. **Royalties on the shared env and shared Supabase client.** It uses `@supabase/ssr` with its own cookie format and an empty `VITE_COOKIE_DOMAIN` (set blank on purpose for localhost dev). It has a TEMP DEBUG `console.log` in `src/lib/supabaseClient.js`. Moving it signs its users out once.
2. **Hosting.** Move each live site to deploy from this repo (Root Directory per app). Hosting for platform, admin, royalties not recorded yet.
3. **Admin and royalties onto the shared Supabase client.** Currently localStorage (admin) and a different cookie format (royalties). One-time sign-out.
4. **More shared code.** 60 files in `apps/*/src` are identical copies: utils, hooks, theme, UserContext, common components, moved one group at a time.
5. **Delete orphaned Firebase `functions/`** in `apps/platform` and `apps/admin` after confirming YouTube stats and stream-summary aggregation exist in Supabase.
6. **Review `supabase/functions/_shared`** diff before any redeploy.
7. **Payments:** `verify-paystack-payment` and `verify-flutterwave-payment` trust a client-declared amount. Fix server-side.
8. **Cleanup:** `spotify-artist-search` (repo only), probe/test functions, `visualizer({ open: true })` in vite configs, stray `R` line in `apps/dashboard/.env`.
9. **Archive the four old GitHub repos** after all deploys run from this repo.

## Rules

- Never run `supabase functions deploy` or `supabase db push` without diffing against production.
- Keep this repo private (migrations include user data fixes).
- Never put a secret in a `VITE_` variable: Vite ships it to every visitor.
- Move shared code one piece at a time; rebuild all four apps after each move.

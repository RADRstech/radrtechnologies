# Radr Technologies - Status

_Last updated: 2026-12-20_

Company site for Radr Technologies (web apps, mobile apps, frontend, backend, payment systems and gateway integrations).
Working address for now: **tech.artistradr.com**. radrtechnologies.com is not bought yet.
Hosting: **cPanel**. Deploy by building locally with bash and uploading the zip in cPanel File Manager.

## Brand palette (sampled from the logo files)

| Role | Hex |
|---|---|
| Navy (background) | #01132E |
| Navy raised (panels) | #082543 |
| Lime (accent, buttons) | #CFF718 |
| Green | #2DE368 |
| Deep green | #03A56A |
| Text | #EAF4EE |
| Muted text | #9DB2C8 |

## Done

- [x] LinkedIn, Facebook Page and Instagram (business) profiles set up and connected to Buffer (free plan)
- [x] GitHub repo created and first push done (RADRstech/radrtechnologies)
- [x] Planning docs in `docs/` (01 to 06) and first-post copy in `content/`
- [x] Supabase project "RADR Technologies" created. Tables `enquiries` and `portfolio_projects` exist with Row Level Security on (checked 2026-12-20, both empty)
- [x] Launch post published on 2026-12-20 (LinkedIn, Facebook, Instagram) with the "Now Live" graphic
- [x] Posts scheduled in Buffer for 9:00 am Lagos time, on all three channels, each with its own graphic:
  - Mon 21 Dec: What we build
  - Tue 22 Dec: Stop chasing payments
  - Wed 23 Dec: 3 questions before you build
  - Fri 25 Dec: Build it in 2027 (Christmas)
- [x] Instagram and marketing skills added (ig-reel, ig-caption, ig-human, copywriting, offers, pricing, site-architecture, prospecting, cold-email, content-strategy)
- [x] Brand palette confirmed from the logo files (table above)
- [x] Hosting decided: cPanel
- [x] Coming-soon page built in `site/` (logo, palette, email and WhatsApp buttons, what-we-build list). Built and checked on desktop and phone widths, **not uploaded yet**

## In progress

- [ ] Upload the coming-soon page to tech.artistradr.com (see "Deploy" below)
- [ ] Instagram profile rebuild (name field, bio, link, highlights, pinned posts)
- [ ] First voice-over reel ("Paid at 2am"): script written and timed. Waiting on the voice audio (AI voice clone of the owner's own voice, or a fresh recording)

## Deploy the coming-soon page

```bash
cd path/to/radrtechnologies
git pull
export CONTACT_EMAIL="your public email"
export WHATSAPP_NUMBER="digits only with country code, no + or spaces"
bash site/build.sh
```

Then in cPanel: File Manager > the tech.artistradr.com document root > Upload `site/radr-coming-soon.zip` > Extract. Open the address and check both buttons. When AutoSSL shows a valid certificate for the subdomain, remove the `#` from the three HTTPS lines in `.htaccess`.

## Next

1. Run the deploy above. Every scheduled post links to the site and the first goes out Mon 21 Dec, 9:00 am.
2. Update the Instagram profile and put tech.artistradr.com in the bio link.
3. Create the admin login in Supabase (Authentication > Users), then add the owner-only policies so enquiries can be read.
4. Stage 1 of `docs/06-implementation-plan.md`: build the full site skeleton so it works on cPanel (static files, or a Node.js app if your cPanel has that option).
5. Schedule the next batch of posts (week of 28 Dec) and publish the first reel.

## Open decisions

- Public contact email and WhatsApp number (needed to run the build)
- Pricing and packages (not set)
- How the full site is built for cPanel: static build or cPanel Node.js app
- Whether the 90-day targets in the README stay as written

## Rules

- This repo is **public**. Never commit `.env` files, Supabase secret or service-role keys, payment keys or tokens. Check `git status` before every commit.
- Only the Supabase public (publishable) key ever goes in the frontend.
- Posts go out through Buffer. Check the copy and the graphic before anything is published.
- The email and WhatsApp number in the coming-soon page are public on purpose. Use business ones.

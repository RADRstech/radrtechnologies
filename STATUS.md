# Radr Technologies: Repo Status

_Last updated: 2026-12-21_

Radr Technologies builds web apps, mobile apps and payment systems. This repo holds the company site. It is separate from Free Republick.

## Layout

```
radrtechnologies/
└── site/
    ├── build.sh        fills email and WhatsApp placeholders, builds site/dist and the cPanel zip
    └── src/
        ├── index.html    home page
        ├── pricing.html  pricing page
        ├── styles.css    shared design system (tokens, spacing scale, components)
        └── assets/       logo mark and images
```

- Live address for now: tech.artistradr.com. Plan to buy radrtechnologies.com later.
- Plain HTML and CSS. No npm or package.json needed.

## Build and test

```bash
cd ~/radrtechnologies
export CONTACT_EMAIL="your@email.com"
export WHATSAPP_NUMBER="234XXXXXXXXXX"   # digits only, with country code
bash site/build.sh
python3 -m http.server 8081 --directory site/dist
```

Open http://localhost:8081/ and http://localhost:8081/pricing.html. Upload `site/radr-coming-soon.zip` to cPanel (File Manager, the document root for tech.artistradr.com, upload and extract).

## Done

- [x] Home page and pricing page on one shared design system (`styles.css`)
- [x] Wide desktop layout with 3 cards across; stacks to 2 on tablet and 1 on phone
- [x] Pricing page with prices in naira
- [x] Build script fills placeholders in every page

## Current prices (naira)

| Package | Price |
|---|---|
| Starter Page (up to 5 pages, .com domain and hosting for the first year) | 125,000 |
| Business Site + Payments (up to 10 pages, Paystack or Flutterwave checkout) | 250,000 |
| Get Paid Full (adds order records and an admin screen) | 400,000 |
| Custom web or mobile app | from 800,000, after a 30,000 scoping session credited to the build |
| Care Essential | 25,000 a month |
| Care Payments | 45,000 a month |

Domain and hosting for packages other than the Starter Page are bought by the client from Hostinger or HostKing, in their own name, at cost. The hosting and domain renewal add-on is removed for now.

## Open

1. Upload the latest build to cPanel and check tech.artistradr.com/pricing.html on a phone.
2. Confirm the email address used in the build is an inbox that is read.
3. Design feedback from the owner is pending.
4. Write the "BUILD" DM reply with the final prices for the "Paid at 2am" reel.
5. Buy radrtechnologies.com.
6. Set up Supabase for Radr and write the planning documents.
7. Decide whether the repo should commit under a Radr identity instead of a personal one.

## Rules

- Keep prices on the pricing page in step with what has been quoted to clients.
- Only promise on the page what can be delivered (timelines, care-plan duties).
- Never put a secret in the site files. The email and WhatsApp number are public on purpose.

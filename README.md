# Radr Technologies

Web and mobile app development: websites, web apps, mobile apps, frontend, backend, payment systems and gateway integrations.

Site (working address): tech.artistradr.com

## What is in this repo

| Path | What it holds |
|---|---|
| `STATUS.md` | Where the project stands: done, in progress, next, open decisions, brand palette, deploy steps |
| `docs/01-product-requirements.md` | What the site must do |
| `docs/02-technical-requirements.md` | Tools and rules for building it |
| `docs/03-app-flow.md` | Pages and click paths |
| `docs/04-design-brief.md` | Brand colours, fonts, layout |
| `docs/05-backend-schema.md` | Supabase tables and security rules |
| `docs/06-implementation-plan.md` | Build order, with the status of each stage |
| `content/first-post.md` | Launch post copy and follow-up posts |
| `site/` | Coming-soon page: `src/` is the page, `build.sh` makes the zip to upload to cPanel |

## Stack

Supabase for the database and authentication, GitHub for the code, cPanel for hosting, Buffer for scheduling posts to LinkedIn, Facebook and Instagram.

## Security

This repo is public. Never commit secrets: no `.env` files, no Supabase secret or service-role keys, no payment keys. Only the public (publishable) Supabase key may be used in the frontend.

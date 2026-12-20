# 6. Implementation Plan - Radr Technologies company site

_Status updated 2026-12-20_

Five stages. Each ends with something you can test yourself.

| Stage | What gets built | You sign off when | Status |
|---|---|---|---|
| 1. Foundations | GitHub repo, Supabase project, schema and security rules from doc 5, project skeleton deployed to tech.artistradr.com | The empty site loads on the subdomain and the database accepts a test enquiry | **In progress.** Repo done. Supabase project and both tables done with security on. Hosting chosen (cPanel). Coming-soon page live on tech.artistradr.com with working email and WhatsApp buttons. Admin login, owner policies and the full site skeleton still to do |
| 2. Enquiry flow (riskiest first) | Enquiry form, saving to Supabase, owner email alert, thank-you page, error handling | You submit 3 test enquiries, including a bad one, and each behaves as doc 3 says | Not started |
| 3. Public pages | Home, Services, About and contact, in the brand design | You read every page on your phone and agree with every word | Not started |
| 4. Portfolio and admin | Admin login, enquiry list, portfolio manager, 2 case studies | You log in, change an enquiry status, publish a project | Not started |
| 5. Launch | Final content, analytics, social profile links updated to the site | Site is live, links in bio work, first real enquiry path tested end to end | Not started |

## Why this order
The enquiry form is the part that makes money and the part that can silently fail, so it is built and tested first. Looks come after it works.

## Hosting note
The site is hosted on cPanel. The full site must be built as static files, or as a Node.js app if your cPanel offers that. Decide this before Stage 1 is signed off.

## Alongside the build: social posting
Posts run through Buffer at 9:00 am Lagos time, one post per slot. The launch post, "What we build", "Stop chasing payments" and "3 questions" are out. Five posts are scheduled: two on LinkedIn (21 and 22 Dec) and the Christmas post on all three channels (25 Dec). Instagram profile score is 58/100 and the fixes are listed in STATUS.md. Next batch to schedule: week of 28 Dec.

## What you need to provide
- Service descriptions in your words
- 2 portfolio items (real or demo builds)
- Pricing and packages
- Voice audio for the first reel

## Before building starts: checklist
- [ ] Feature list read and agreed
- [ ] Tools fixed (doc 2)
- [ ] Page and click map read (doc 3)
- [x] Real colours confirmed (doc 4 fonts still to confirm)
- [ ] Data and access rules read (doc 5)
- [ ] Build order and sign-offs agreed (this doc)

# 6. Implementation Plan - Radr Technologies company site

Five stages. Each ends with something you can test yourself.

| Stage | What gets built | You sign off when |
|---|---|---|
| 1. Foundations | GitHub repo, Supabase project, schema and security rules from doc 5, project skeleton deployed to tech.artistradr.com | The empty site loads on the subdomain and the database accepts a test enquiry |
| 2. Enquiry flow (riskiest first) | Enquiry form, saving to Supabase, owner email alert, thank-you page, error handling | You submit 3 test enquiries, including a bad one, and each behaves as doc 3 says |
| 3. Public pages | Home, Services, About and contact, in the brand design | You read every page on your phone and agree with every word |
| 4. Portfolio and admin | Admin login, enquiry list, portfolio manager, 2 case studies | You log in, change an enquiry status, publish a project |
| 5. Launch | Final content, analytics, social profile links updated to the site | Site is live, links in bio work, first real enquiry path tested end to end |

## Why this order
The enquiry form is the part that makes money and the part that can silently fail, so it is built and tested first. Looks come after it works.

## What you need to provide
- Final logo files and confirmed hex codes
- Public contact email and WhatsApp number
- Service descriptions in your words
- 2 portfolio items (real or demo builds)

## Before building starts: checklist
- [ ] Feature list read and agreed
- [ ] Tools fixed (doc 2)
- [ ] Page and click map read (doc 3)
- [ ] Real colours and fonts confirmed (doc 4)
- [ ] Data and access rules read (doc 5)
- [ ] Build order and sign-offs agreed (this doc)

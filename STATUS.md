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
- [x] Instagram and marketing skills added (ig-reel, ig-caption, ig-human, copywriting, offers, pricing, site-architecture, prospecting, cold-email, content-strategy)
- [x] Brand palette confirmed from the logo files
- [x] Hosting decided: cPanel
- [x] Coming-soon page built, uploaded and **live at tech.artistradr.com**. Email and WhatsApp buttons tested and working (2026-12-20)
- [x] Launch post published on 2026-12-20 on LinkedIn, Facebook and Instagram
- [x] Posts published on 2026-12-20: "What we build" on all three channels. "Stop chasing payments" and "3 questions before you build" on Instagram and Facebook
- [x] Instagram profile work started: name field changed to "RADR || Payment Systems & Apps", two posts pinned ("3 questions", "What we build"), first story posted. Profile score 58/100 (first pass was 37)

## Scheduled in Buffer (9:00 am Lagos time)

| Date | Channel | Post |
|---|---|---|
| Mon 21 Dec | LinkedIn | Stop chasing payments |
| Tue 22 Dec | LinkedIn | 3 questions before you build |
| Fri 25 Dec | LinkedIn, Instagram, Facebook | Christmas: Build it in 2027 |

The Christmas posts went out early by mistake on Instagram and Facebook and were deleted by hand, then rescheduled. LinkedIn rejected three posts when several were sent at once (rate limit), so those were rescheduled.

## In progress

- [ ] Instagram profile fixes (see "Next"). Current score 58/100
- [ ] First voice-over reel ("Paid at 2am"): script written and timed. Waiting on the voice audio (AI voice clone of the owner's own voice, or a fresh recording)

## Next

1. **Fix the Instagram bio link.** It still reads `tech.artisradr.com` (missing the "t"). Change it to `tech.artistradr.com`. The Christmas post tells people to tap the link in bio.
2. Replace the Instagram bio with the new text (the old one is still showing).
3. Create Instagram highlights: "What we build", "How it works", "Contact".
4. Make post graphics 1080x1350 (4:5) with text kept in the centre. The Instagram grid crops square images and cuts off the left side of the text.
5. Create the admin login in Supabase (Authentication > Users), then add the owner-only policies so enquiries can be read.
6. Stage 1 of `docs/06-implementation-plan.md`: build the full site skeleton so it works on cPanel (static files, or a Node.js app if your cPanel has that option).
7. Schedule the next batch of posts (week of 28 Dec), one post at a time with gaps between them.
8. Publish the first reel once the voice audio is ready.

## Open decisions

- Pricing and packages (not set)
- How the full site is built for cPanel: static build or cPanel Node.js app
- Whether the 90-day targets in the README stay as written

## Rules

- This repo is **public**. Never commit `.env` files, Supabase secret or service-role keys, payment keys or tokens. Check `git status` before every commit. Add files by name rather than `git add -A`.
- Keep the skill zip files out of the repo.
- Only the Supabase public (publishable) key ever goes in the frontend.
- Posts go out through Buffer. Check the copy and the graphic before anything is published.
- Never publish a batch of posts at once. LinkedIn blocks bursts. Schedule posts one per slot, and never publish a dated post (like Christmas) early.

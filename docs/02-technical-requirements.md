# 2. Technical Requirements - Radr Technologies company site

Version 1. These are suggested choices; change any you prefer.

| Area | Choice | Why, in plain English |
|---|---|---|
| Website | Next.js (React) | One codebase for the public site and the admin view |
| Database | Supabase (PostgreSQL) | Holds enquiries and portfolio; you are already setting it up |
| Admin login | Supabase Auth, email plus one-time code | Only you can see enquiries; no passwords to forget |
| Code | GitHub (open project) | Version history; the code can double as a portfolio piece |
| Hosting | Vercel (suggested) | Pushing to GitHub updates the live site automatically |
| Domain | tech.artistradr.com now; radrtechnologies.com later | Subdomain is free and fast; move when budget allows |
| Email | Business email on your own domain once bought; a free address until then | Enquiry alerts and replies |
| Social posting | Buffer (free plan) | Schedule posts to LinkedIn, Instagram, Facebook |
| Backups | Supabase daily backups (check plan limits) | A bad day can be undone |

## Connects to
Buffer (content), Supabase (data), GitHub (code), a scheduling link for intro calls.

## Public repo warning
Because the GitHub project is open, never commit secrets. Keep Supabase keys and any API keys in environment variables, never in code. Only the public "anon" key may appear in client code, and only with Row Level Security turned on.

## Decisions still needed
1. Hosting: Vercel or another provider?
2. Which scheduling tool for intro calls?
3. Company email address to use publicly
4. Exact subdomain DNS setup under artistradr.com (CNAME to the host)

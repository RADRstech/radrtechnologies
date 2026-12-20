# 5. Backend Schema - Radr Technologies company site

In plain English first, then starter SQL for Supabase.

| Record | What's stored | Who can see it |
|---|---|---|
| Enquiry | Name, email, phone/WhatsApp, project description, budget range, timeline, status, owner notes, created date | Owner only. Visitors can create one but never read any |
| Portfolio project | Title, summary, services used, image links, link, published yes/no | Published ones: everyone. Drafts: owner |
| Admin user | Login email | Owner |

## Rules
- Visitors can only submit an enquiry; they can never read, change or delete any
- Only the owner can read, edit or delete enquiries and projects
- No card details are ever stored; payment providers hold those
- Enquiries hold personal data (name, phone, email). Collect only what is needed and delete old ones on request

## Starter SQL

```sql
create table enquiries (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz default now(),
  name text not null,
  email text not null,
  phone text,
  project_description text not null,
  budget_range text,
  timeline text,
  status text not null default 'new'
    check (status in ('new','contacted','proposal_sent','won','lost')),
  owner_notes text
);

create table portfolio_projects (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz default now(),
  title text not null,
  summary text not null,
  services text[],
  image_urls text[],
  link text,
  published boolean not null default false
);

alter table enquiries enable row level security;
alter table portfolio_projects enable row level security;

-- Visitors may submit enquiries only
create policy "anyone can submit enquiry" on enquiries
  for insert to anon, authenticated with check (true);

-- Public can read published projects
create policy "public reads published projects" on portfolio_projects
  for select using (published = true);

-- Owner access: replace with your admin user's ID after you sign up
create policy "owner full access enquiries" on enquiries
  for all to authenticated
  using (auth.uid() = 'YOUR-ADMIN-USER-ID')
  with check (auth.uid() = 'YOUR-ADMIN-USER-ID');

create policy "owner full access projects" on portfolio_projects
  for all to authenticated
  using (auth.uid() = 'YOUR-ADMIN-USER-ID')
  with check (auth.uid() = 'YOUR-ADMIN-USER-ID');
```

Test after setup: using the public anon key, confirm you can insert an enquiry but cannot select from it.

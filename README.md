# Support Center — Phase 1 (user-facing, this repo)

## 1. Run the migration
Paste `supabase/migrations/20260719_support_center.sql` into the Supabase SQL
editor for your project (the same project this app *and* your admin app both
connect to) and run it. It creates:

- `support_agents` — staff allowlist, drives every RLS check
- `support_tickets`, `support_ticket_messages`, `support_ticket_attachments`
- `notifications` — generic, reusable table (not support-specific)
- RLS policies, realtime publication, and a private `support-attachments`
  storage bucket

At the bottom of the file there's a commented `insert` — run that once for
yourself with your own `auth.users` id so you show up as an agent (needed
to test the admin side once Phase 2 lands).

## 2. Copy files into your repo
```
src/hooks/useSupportTickets.js
src/hooks/useTicketThread.js
src/hooks/useNotifications.js
src/components/NotificationBell.jsx
src/pages/Support/constants.js
src/pages/Support/SupportCenter.jsx
src/pages/Support/NewTicket.jsx
src/pages/Support/TicketDetail.jsx
src/pages/Support/components/TicketChips.jsx
src/pages/Support/components/TicketCard.jsx
```

These assume (matching your existing code):
- `supabase` client at `src/supabase.js`
- `useUser()` at `src/context/UserContext.js` returning `{ user }`
- MUI + `react-router-dom`

## 3. Add routes (App.jsx)
Drop these in wherever your other `/dashboard/*` routes live — they should
sit behind whatever auth guard your dashboard already uses:

```jsx
import SupportCenter from "./pages/Support/SupportCenter";
import NewTicket      from "./pages/Support/NewTicket";
import TicketDetail   from "./pages/Support/TicketDetail";

<Route path="/dashboard/support"          element={<SupportCenter />} />
<Route path="/dashboard/support/new"      element={<NewTicket />} />
<Route path="/dashboard/support/:ticketId" element={<TicketDetail />} />
```

## 4. Add the notification bell
In your dashboard header/navbar:
```jsx
import NotificationBell from "../components/NotificationBell";
// ...
<NotificationBell />
```

## 5. Confirm realtime is on
Supabase → Database → Replication → make sure `support_tickets`,
`support_ticket_messages`, and `notifications` are in the `supabase_realtime`
publication (the migration adds them, but worth a glance if replies aren't
appearing live).

## What's NOT in this phase (comes in Phase 2, admin repo)
- Admin ticket inbox (filter by category/priority/status)
- Assign-to-agent picker
- Chat-style agent reply UI
- Analytics: response time, resolution rate
- Bulk actions / saved views

## Notes on scope decisions made for you
- **No outbound email.** Per your call, this is in-app notifications only —
  no Resend involved. Easy to bolt on later (a Postgres trigger → edge
  function → Resend) if you change your mind; the `notifications` table
  already has everything an email job would need.
- **KB search is a local static index** (`KB_ARTICLES` in
  `SupportCenter.jsx`) matching your existing `/support/knowledge-base/*`
  routes. If you want the KB itself to be DB-backed/CMS-editable later, say
  the word and I'll add a `kb_articles` table + admin editor for it.
- **Rich text on ticket description** uses a minimal contentEditable
  (bold/italic/list) instead of a heavy editor dependency. If your app
  already has a rich text component elsewhere (e.g. for community posts),
  tell me and I'll swap it in instead.

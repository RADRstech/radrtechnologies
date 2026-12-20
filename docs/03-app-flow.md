# 3. App Flow - Radr Technologies company site

## Visitor main path
1. Home page
2. Reads services or opens Portfolio
3. Clicks "Start a project"
4. Enquiry form (name, email, phone/WhatsApp, what you need, budget range, timeline)
5. Submit
6. Thank-you page: "We'll reply within one business day" plus intro call booking link

## Other visitor paths
- Home > Services > "Start a project" (goes to the form)
- Home > Portfolio > case study > "Start a project"
- Any page > Contact > email or social links

## Owner path
1. /admin > enter email > receive one-time code > log in
2. Enquiries list (newest first, status: new, contacted, proposal sent, won, lost)
3. Open an enquiry > change status, add private notes
4. Portfolio manager > add or edit a project

## When something goes wrong

| Problem | What happens |
|---|---|
| Form submitted with missing details | Form stays filled in, missing fields highlighted, message says which |
| Submission fails (network or server) | "Something went wrong. Your message was not sent. Email us at [address] or message us on WhatsApp." Typed text is kept |
| Spam bot submits form | Hidden honeypot field and rate limit reject it quietly |
| Wrong or expired login code | Message shown, "Send a new code" button |
| Someone opens /admin without logging in | Redirected to the login page |
| Page not found | 404 page with links to Home, Services, Start a project |

## Check for dead ends
Every error above ends somewhere the visitor can still contact you.

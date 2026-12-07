# JOB ON TAP — starter website

**Tagline:** Just tap and get JOB.

This is a responsive, static website prototype for a global + India-focused job discovery platform. It is designed to be easy for a beginner to publish.

## Included in this starter

- Responsive landing page and JOB ON TAP branding
- Sample job cards with keyword, location and job-type filters
- All / Remote / Internship / Saved tabs
- Save jobs and remember them in the browser
- Quick profile form (stored in browser local storage)
- Resume file picker (does **not** upload the file)
- Job detail view
- Application email template generator (template-based, not AI)
- Copy email draft
- Application tracker (browser local storage)
- Privacy explanation modal

## Important limitations — read before publishing

This is a working **front-end prototype**, not yet a production job platform. The listed jobs are fictional sample records for demonstration and must not be represented as real vacancies. It does not yet have:

- Real job-feed/API connections or verified vacancy refresh
- Real user accounts, cloud database or cross-device sync
- AI model integration (the email is a starter template)
- LinkedIn import (do not scrape LinkedIn or collect passwords)
- Hiring manager/contact discovery
- Gmail sending or OAuth
- Employer posting portal or production admin panel
- Payments, subscriptions or advertising integration

The prototype stores profile text, saved jobs and application tracker data in the visitor's browser. It does not upload resumes or send application emails.

## Publish free with Cloudflare Pages (recommended for this static starter)

1. Extract this ZIP on your computer.
2. Create a free account at https://github.com/ and sign in.
3. Create a new **public** repository, for example `job-on-tap`.
4. Upload `index.html`, `styles.css`, `app.js`, and `README.md` to the repository root. (Do not upload the ZIP as the only file.)
5. Create a free account at https://dash.cloudflare.com/ and open **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
6. Select your `job-on-tap` GitHub repository.
7. For this plain static site, use:
   - Framework preset: **None**
   - Build command: leave blank
   - Build output directory: `/` (or the repository root, if the dashboard asks for a directory)
8. Click **Save and Deploy**.
9. Cloudflare will give you a public address similar to `https://job-on-tap.pages.dev`.

Alternative: Vercel can also host this static site. Import the GitHub repository at https://vercel.com/ and deploy with no build command and the project root as the output.

Free provider plans and dashboard wording can change. Review current provider limits before launch.

## How to update the site

Edit the files in GitHub or on your computer and push/upload the changes. Cloudflare Pages will redeploy after each Git update.

## Before accepting real job seekers

1. Replace all sample jobs with verified listings from employers or permitted feeds/APIs. Show source and last-verified date.
2. Add a backend and database, for example Supabase. Never put secret API keys in browser JavaScript.
3. Add secure authentication, consent, account deletion, privacy policy and terms.
4. Use an authorized AI API for resume parsing, matching and drafting. Tell users what is automated and let them review outputs.
5. Add Gmail OAuth only with clear user consent; never ask for Gmail passwords.
6. Add anti-scam checks, report-job controls and a process to remove expired or fraudulent listings.
7. Test accessibility, mobile layout, security and data handling.

## Suggested production architecture

- Frontend: Next.js or this static UI
- Database/auth: Supabase (Postgres + Auth)
- File storage: private Supabase Storage bucket with strict access rules
- Job ingestion: employer submissions and licensed/authorized feeds
- AI: server-side API route calling an AI provider
- Email: Gmail OAuth or an email provider with explicit user authorization
- Hosting: Cloudflare Pages / Vercel (check framework support and free limits)

Do not promise guaranteed employment, guaranteed job matches or verified hiring contacts unless the service can substantiate those claims.

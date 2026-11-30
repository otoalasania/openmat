# PRD — OpenMat (working name) · v2

## 1. Problem
BJJ practitioners who travel, move cities, or whose gym is closed can't easily find open mats.
Info is scattered across Instagram posts, stories and WhatsApp groups, and is often outdated.
Existing apps fail mainly because **data goes stale** — nobody updates them.

## 2. Solution
One mobile-first website (PWA) showing open mats near you: where, when, gi/no-gi, price.
AI turns messy gym posts (captions, screenshots) into clean, structured schedules.
A human (admin) approves everything before it's published.

## 3. Users & roles
- **Visitor** — no login; browses map, list, gym and city pages, uses search
- **User** — logged in; can submit posts and report outdated info
- **Admin** — reviews and approves AI-extracted data, manages gyms
- **Gym owner** — v2 only

## 4. v1 Scope (Finder)
1. **Map + list** of open mats near the user
2. **Filters** — day, gi/no-gi, price (free/paid), distance
3. **Smart search** — natural language ("no-gi Saturday morning Alicante") → filters
4. **Submit** (logged-in only) — paste caption and/or upload screenshot → AI classifies + extracts → moderation queue
5. **Moderation queue** — admin sees editable AI result, approves / edits / rejects
6. **Freshness** — "verified X days ago" badge, "this is outdated" report button (logged-in), stale entries flagged automatically
7. **SEO pages** — city pages (`/[locale]/alicante`), gym pages (`/[locale]/gyms/[slug]`), sitemap, metadata, structured data
8. **i18n** — English + Spanish UI (locale in URL)
9. **PWA** — installable, mobile-first, app icon. (Offline support → v2)

## 5. Out of scope (v1)
Payments, booking, chat/social, native mobile app, Instagram auto-import, gym owner accounts, offline mode.

## 6. Events model
- **Recurring** — weekly open mat ("every Saturday 11:00–13:00")
- **One-off** — single-date event ("this Sunday, special guest")
- **Exceptions** — a date-specific change to a recurring mat: `cancelled` or `changed` (new time)
- The UI shows the real upcoming sessions = recurring rules + one-offs − cancellations
- All times in **Europe/Madrid**

## 7. AI pipeline
1. **Input** — text and/or image (max size limit)
2. **Classify** → `open_mat | cancelled | regular_class | seminar | not_relevant` + confidence + reason
3. **Extract** (only if open_mat/cancelled) → gym name, recurring or one-off, weekday/date, start/end time, gi/no-gi, price, members-only, notes. Unknown fields = `null`, never guessed
4. **Validate** with Zod
5. **Match gym** — match extracted gym name to an existing gym; if no match, admin creates a new gym
6. **Route** — confidence ≥ 0.85 → "suggested" (one-click approve); below → "check manually"
7. **Traceability** — save model name + prompt version with every result
8. **Nothing is published without human approval in v1**

## 8. Evals
- 30+ real posts, hand-labelled (expected type + fields)
- **Real posts kept private** (not committed; e.g. gitignored local folder or private storage). Public repo only contains the eval script + a few fake example cases
- Script runs pipeline on all cases and reports accuracy per field
- Target: classification ≥ 90%, field extraction ≥ 85%
- Run evals after every prompt change; record results per prompt version

## 9. Location
- **User** — browser location (with permission); fallback: pick a city
- **Gyms** — address → coordinates via a geocoding service
- Distance queries with PostGIS

## 10. Data model (draft)
- `users` — role: user / admin
- `gyms` — name, slug, address, city, location (PostGIS point), instagram, website
- `open_mats` — gym_id, type (recurring/one_off), weekday or date, start_time, end_time, style (gi/nogi/both), price, members_only, notes, last_verified_at, status
- `open_mat_exceptions` — open_mat_id, date, type (cancelled/changed), new_start_time, new_end_time
- `submissions` — user_id, raw_text, image_url, ai_result (JSON), type, confidence, model, prompt_version, status (pending/approved/rejected), reviewed_by
- `reports` — user_id, open_mat_id, reason, created_at, resolved

## 11. Security, abuse & costs
- Auth: Better Auth (email + Google)
- Rate limits on submit, report and smart search (Upstash)
- Cloudflare Turnstile on submit
- Image size/type limits
- Monthly AI spending cap
- Secrets only in env vars, never committed

## 12. Legal (EU/Spain)
- Privacy policy (EN + ES), GDPR basics: account deletion, data export
- "Request removal" contact for gyms
- Only public business info about gyms is shown

## 13. Analytics
Simple, privacy-friendly analytics (Vercel Analytics or Plausible) — no cookie banner needed.

## 14. Stack
Next.js (App Router) + TypeScript · Tailwind + shadcn/ui · next-intl · Neon Postgres + PostGIS + Drizzle · Better Auth · Zod · nuqs · Vercel AI SDK · Vercel Blob · MapLibre + free tiles · Serwist (PWA) · Vitest + Playwright · Upstash rate limit · Cloudflare Turnstile · Sentry (launch week) · Vercel + GitHub Actions

## 15. Launch scope
Alicante + Valencia only. 15–30 real gyms seeded manually.

## 16. Success metrics
- Eval targets met
- 5 real people use it to find a mat (measured in analytics)
- A recruiter understands the project in 10 seconds
- Lighthouse 90+ on mobile

## 17. Roadmap
- **v1** — Finder (this doc)
- **v2** — Gym dashboard (gyms manage own schedule → fixes stale data), Instagram Business Discovery import, duplicate detection with embeddings, offline mode, weekly "new mats near you" email
- **v3** — Native app (Expo), if v1/v2 get real usage

## 18. Team process
- Team lead (Oto): writes issues, moves tasks to Ready, reviews and merges every PR
- AI agents: Planner, Backend, Frontend, AI engineer, QA, Security
- Board: Backlog → Ready → In Progress → In Review → Done
- One task in progress at a time; no merge without explanation

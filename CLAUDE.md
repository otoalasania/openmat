@AGENTS.md

# OpenMat

Mobile-first PWA to find BJJ open mats. AI turns gym posts into structured schedules; an admin approves everything.
Full product spec: @docs/PRD.md (read only the section you need).

## Team process (strict)
- Oto is the **team lead**. He decides scope, moves tasks, reviews and merges. Never merge, never push to `main`.
- Only work on a GitHub issue that Oto has moved to **Ready**. If none is given, ask — never pick work yourself.
- **One task at a time.** Do not start the next task until Oto has reviewed the current PR.
- Flow: issue → branch `type/<issue-number>-short-slug` → small commits → PR with the template → stop and wait.
- If the task is bigger than expected or unclear: stop and ask. Do not expand scope.

## Stack
Next.js App Router + TypeScript (strict) · Tailwind + shadcn/ui · next-intl (en, es) · Neon Postgres + PostGIS + Drizzle · Better Auth · Zod · nuqs · Vercel AI SDK · Vercel Blob · MapLibre · Serwist · Vitest + Playwright · pnpm

## Conventions
- Conventional commits: `feat:`, `fix:`, `chore:`, `test:`, `docs:`, `refactor:`
- Server Components by default; `"use client"` only when needed
- Validate all external input with Zod (forms, API, AI output)
- All user-facing text goes through next-intl (en + es)
- Times stored and shown in Europe/Madrid
- No new dependency without saying why in the PR

## Security
- Never read, print or edit `.env*` files. Never commit secrets.
- Every query on user data must check the user's role/ownership.
- Rate limit anything that calls AI or accepts uploads.

## Token budget (important)
- Keep tasks small. Read only files you need; don't scan the whole repo.
- Don't paste long logs; summarize them.
- Prefer the cheapest agent that can do the job (see `.claude/agents/`).
- When done with a task, say "Done — ready for review" and stop.

## Commands
- `pnpm dev` · `pnpm lint` · `pnpm typecheck` · `pnpm test` · `pnpm test:e2e`
- Before opening a PR: `pnpm lint && pnpm typecheck && pnpm test` must pass.

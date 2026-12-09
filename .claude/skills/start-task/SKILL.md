---
description: Start work on one Ready issue — read it, plan, build on a branch, open a PR, then stop.
disable-model-invocation: true
argument-hint: [issue-number]
---

## Issue
!`gh issue view $ARGUMENTS`

## Instructions
1. Read the issue. Pick the right agent by its label (backend-dev, frontend-dev, ai-engineer, qa-tester, security-reviewer).
2. Show Oto a short plan (max 6 lines: files to touch, approach, risks). **Wait for his OK.**
3. Create branch `type/$ARGUMENTS-short-slug` from latest `main`.
4. Build only what the acceptance criteria ask. Small commits, conventional messages.
5. Run `pnpm lint && pnpm typecheck && pnpm test`.
6. If the change touches auth, user data, uploads or AI: run the security-reviewer agent.
7. Push and open a PR with `gh pr create` using the PR template, including "Closes #$ARGUMENTS".
8. Say "Done — ready for review" and stop. Do not start anything else.

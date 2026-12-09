---
description: Daily standup — short summary of the board, open PRs and blockers. Use when Oto says standup or asks what's going on.
disable-model-invocation: true
model: haiku
allowed-tools: Bash(gh issue list*), Bash(gh pr list*), Bash(gh project item-list*), Bash(git log*)
---

## Board
!`gh project item-list 1 --owner otoalasania --format json --limit 50 --jq '.items[] | "\(.status) | #\(.content.number) \(.title)"' 2>/dev/null || echo "Board not readable — run: gh auth refresh -s project"`

## Open PRs
!`gh pr list --limit 10`

## Recent commits
!`git log --oneline -5`

## Instructions
Give a standup in max 8 lines:
- ✅ Done since last time
- 🔨 In progress / 👀 waiting for Oto's review
- 🚧 Blockers
- 👉 Suggested next task from Ready or Backlog (suggest only — Oto decides)

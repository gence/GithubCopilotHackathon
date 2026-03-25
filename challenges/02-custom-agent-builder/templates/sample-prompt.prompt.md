---
description: "A reusable prompt for generating a project status report. Invoke with /status-report."
mode: "agent"
tools:
  - github
---

# Project Status Report

Generate a concise status report for the current project.

## Instructions

1. Check the git log for recent commits (last 7 days)
2. List open issues and PRs from GitHub (if available)
3. Summarize what's been done, what's in progress, and what's blocked

## Output Format

```markdown
# Status Report — {{date}}

## Completed This Week
- (list of completed items with PR links)

## In Progress
- (list of in-progress items with assignees)

## Blocked / Needs Attention
- (list of blocked items with reasons)

## Metrics
- Commits this week: X
- PRs merged: X
- Issues closed: X
- Issues opened: X
```

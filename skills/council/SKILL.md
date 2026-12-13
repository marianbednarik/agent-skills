---
name: council
description: 'Use when the user calls for a council or asks for independent opinions from multiple models on a PR, diff, plan, or hard problem.'
---

A request for review alone authorizes inspection and a report in chat. Leave files, commits, and the PR untouched, even if you wrote the change. Only apply fixes or update the PR when the user also asked you to revise or deliver the work.

## Pick reviewers

In T3 Code, check `orchestrator_capabilities`. Use `delegate_task` in parallel at high reasoning effort or the nearest available level. Pick the latest available model in each family:

- Claude: Opus
- Codex: Sol
- Antigravity: Neon

Skip the provider you're running on, even if your model isn't listed. Honor an explicit reviewer list instead of the default selection. Report unavailable reviewers without substituting others.

Outside T3 Code, start one fresh-context subagent, or two if a second angle is worth the cost. If none are available, do the review yourself and disclose that it was not independent.

## Brief reviewers

Give each reviewer the request, relevant guidance, and the material to assess. Keep reviewers read-only and leave out your verdict.

For plans and open decisions, ask each reviewer for a recommendation, the strongest alternative, and what would change their mind. Report where they disagree, why, and what evidence would settle it. Give your own judgment.

For implementation reviews, include the diff and its base, checks already run, and screenshots for UI changes. When delivering the change, address known issues and outstanding comments and run checks before review.

Verify findings as they arrive. Never edit a checkout while a reviewer is reading it. To keep editing in parallel, commit a checkpoint first and use separate worktrees (`isolation: "worktree"` in T3 Code). They include only committed changes.

## Assess findings

Judge each finding by its consequences, regardless of the reviewer's severity label. Report reachable failures, unmet requirements, and real maintenance costs with evidence. Decline unrealistic edge cases, preferences, and unnecessary guards with a brief reason.

For review alone, stop after reporting. When delivering, fix confirmed issues within scope. Prefer changes that delete or narrow code.

## Recheck fixes

Count one pass by all reviewers as a round. Run another round only for changed behavior or an unresolved substantive finding. Give reviewers the changes and how you handled earlier findings. Ask them to check those specific points.

Stop after two rounds, or four for authorization, stored data, or concurrency. Escalate unresolved disagreements at the limit. Identify any behavior changed since the last independent review.

Report what reviewers found, what was fixed and rechecked, what you declined and why, and what remains open. Omit numerical scores.

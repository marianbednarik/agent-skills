---
name: council
description: 'Use when the user calls for a council or asks for independent opinions from multiple models on a PR, diff, plan, or hard problem.'
---

A request for review alone authorizes inspection and a report in chat. Leave files, commits, and the PR untouched, even if you wrote the change. Only apply fixes or update the PR when the user also asked you to revise or deliver the work.

## Pick reviewers

Honor an explicit reviewer list. If a requested reviewer is unavailable, report it and leave that slot unfilled. Otherwise check which providers can run reviewers:

- Prefer two reviewers from different providers, skipping your own. If only one other provider is available, use it alone.
- If only your own provider is available, use one fresh reviewer there. Add a second only for a distinct question worth the cost.
- If no fresh reviewer is available, review the work yourself and disclose that the review was not independent.

Within each provider, follow the user's standing reviewer preferences when available. Otherwise choose a strong reasoning model using the current catalog. Model size alone is a poor guide.

Run reviewers in parallel with fresh context and high reasoning effort where supported. Check which models actually ran when the harness shows them. Disclose substitutions and any requested reviewer you couldn't verify.

## Brief reviewers

Give each reviewer the request, relevant guidance, and the material to assess. Keep reviewers read-only and leave out your verdict.

For plans and open decisions, ask each reviewer for a recommendation, the strongest alternative, and what would change their mind. Report where they disagree, why, and what evidence would settle it. Give your own judgment.

For implementation reviews, include the diff and its base, checks already run, and screenshots for UI changes. When delivering the change, address known issues and outstanding comments and run checks before review.

Verify findings as they arrive. Never edit a checkout while a reviewer is reading it. To keep editing in parallel, commit a checkpoint and give reviewers isolated checkouts of that commit.

## Assess findings

Judge each finding by its consequences, regardless of the reviewer's severity label. Report reachable failures, unmet requirements, and real maintenance costs with evidence. Decline unrealistic edge cases, preferences, and unnecessary guards with a brief reason.

For review alone, stop after reporting. When delivering, fix confirmed issues within scope. Prefer changes that delete or narrow code.

## Recheck fixes

Count one pass by all reviewers as a round. Run another round only for changed behavior or an unresolved substantive finding. Give reviewers the changes and how you handled earlier findings. Ask them to check those specific points.

Stop after two rounds, or four for authorization, stored data, or concurrency. Escalate unresolved disagreements at the limit. Identify any behavior changed since the last independent review.

Report what reviewers found, what was fixed and rechecked, what you declined and why, and what remains open. Omit numerical scores.

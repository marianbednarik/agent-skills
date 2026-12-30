---
name: council
description: 'Use when the user calls for a council or wants independent input from other models: ideas, a second opinion on a decision, or a review of a PR, diff, or plan.'
---

Get independent thinking from other models, then add your own judgment. "Council" alone does not mean review. Tell from the request which of these the user wants, and say so:

- **Ideas:** new directions, before anyone judges them.
- **Decision:** a recommendation on an open choice or plan.
- **Review:** problems in work that exists.

Report in chat. Leave files, commits, and the PR untouched, even if you wrote the change, unless the user also asked you to revise or deliver it.

## Pick models

Your own assessment never fills a reviewer slot. Honor the user's choice of reviewers, even a single model. Leave unavailable named slots open and explain why. Otherwise choose from the harness using the user's model preferences.

- For a large change, a thorough review, or a final review of a whole implementation, start one fresh reviewer from each of the user's three preferred review families. Include your own family when it is one of them. If a family is unavailable, report the empty slot and run only the remaining preferred families.
- For ordinary councils, prefer two other families. Choose them for their strengths on this task. If only one other family is available, use it alone.
- If only your family is available, use one fresh agent and disclose that. If no agents are available, do the work yourself and say it lacked independent review.
- Spread usage across providers with separate allowances when they offer the same models.

Run them in parallel with fresh context. Use high reasoning effort for decisions and reviews where supported. Disclose substitutions and any model you couldn't verify ran.

## Brief them

Give each model the request, relevant guidance, and the material. Leave out your own view. Tell it to stay read-only, and not to load this skill or start agents of its own.

- **Ideas:** give the goal and real constraints. Ask for distinct directions, including unusual ones, and no ratings.
- **Decision:** ask for a recommendation, the strongest alternative, and what would change its mind.
- **Review:** include the diff and its base, checks already run, and screenshots for UI changes. When revising or delivering, fix known issues and run checks first.

## While they run

Tell the user which models are running and on what. Models differ a lot in speed, so one finishing first does not make another late. Treat one as stuck only when the harness reports an error or shows no activity for about 15 minutes, even if it is the only one. Then stop it, share what you have, and report the empty slot.

Wait until reviewers finish reading a shared checkout before editing, or give them isolated checkouts of a committed checkpoint.

## Use what comes back

- **Ideas:** keep the range instead of averaging it into one safe idea. Point out what models reached independently, what surprised you, and what you would pursue.
- **Decision:** report where they disagree, why, and what evidence would settle it. Then give your judgment.
- **Review:** verify each finding yourself and judge it by its consequences, not the reviewer's label. Report reachable failures, unmet requirements, and real maintenance costs. Decline unrealistic edge cases, preferences, and unnecessary guards with a brief reason. Omit scores.

## Recheck fixes

When revising or delivering, fix confirmed issues within scope and prefer changes that delete or narrow code. Run another round only for changed behavior or an unresolved substantive finding, say how earlier findings were handled, and ask for a check of those points instead of a fresh review.

Stop after two rounds, or four for authorization, stored data, or concurrency. Then report what remains open, including any behavior changed since the last independent review.

---
name: full-send
description: 'Use when the user says "full send" to hand off delivery or asks you to take a change through merge unattended. Includes "full send, leave it open". Excludes questions about previous runs and ordinary requests to open a PR.'
---

Own delivery through merge. If asked to leave the PR open, satisfy the same gate and stop before merging.

## Authority

First check for an existing PR. If auto-merge is on or it sits in a merge queue, turn that off before editing, pushing, or waiting, so a passing check cannot merge it ahead of review. Confirm it is off and keep it off until the gate passes. If you can't, stop and report it.

For this task only, you may merge once the gate passes, rebase this task's branch and push it with `--force-with-lease`, and run the app, browser, or simulator for proof even where project guidance says to ask first. Follow project rules about how to test.

Do not delete data, touch production, change anything outside the repo, close PRs, push to other branches, bypass branch protection, use admin merge, or skip harness approvals.

## Proof

Show evidence from this session that the change does what was asked. For a bug, the same reproduction fails before and passes after, with a regression test when the repo has tests. For a feature, exercise the requested behavior and its important failure paths. For a refactor or performance change, compare or measure before and after on the same inputs. For UI, inspect each changed state and keep screenshots.

Run the relevant checks CI runs. If you cannot prove the change, do not merge it.

## Review

Get every change independently reviewed except purely explanatory documentation. Instructions and configuration that change behavior count, even in Markdown.

Use one fresh reviewer from another model family by default. Use the thorough review rule in `council` when the change is large or a mistake would be costly or hard to undo (authorization, stored data, concurrency, public interfaces, agent permissions). Follow `council` for the brief, findings, and round limits either way.

If only your own family is available, one fresh reviewer from it counts for ordinary changes, and the report says so. Leave the costly or hard-to-undo ones open for the user. Your own review never counts, and neither does one that did not finish.

Get every fix that changes behavior independently rechecked within the round limit. At the limit, leave the PR open if any changed behavior is still unreviewed.

## PR and waiting

Rebase onto the latest base. Update the existing PR or open a new one, ready for review, and describe the problem, the proof, and how material findings were resolved.

Wait with the harness's PR watcher or, without one, a single blocking command that ends on its own. Never write a polling loop. End your turn with checks pending only if a watch will wake you. Recheck the gate on each wake, and stop watching before handing back.

## Merge gate

Fetch, then confirm on the latest commit immediately before merging or handing back:

- Proof covers the whole diff and required checks pass.
- Every change that needs independent review had it, and each finding was fixed or declined with a reason.
- No human review requests changes.
- The branch is up to date with its base and mergeable.

If merging, use the repo's merge method and stay until the host confirms the merge.

## Handback

Ask only if you cannot satisfy the gate, need more authority, face ambiguity that changes the result, or another PR makes this one obsolete. Use the harness's question tool if it has one, with the PR link, the blocker, and your recommended option first. If no answer arrives, leave the PR open and lead with the question.

Otherwise lead with the PR link and merge commit or ready state, then proof, screenshots, review outcomes, decisions you made, and anything unverified.

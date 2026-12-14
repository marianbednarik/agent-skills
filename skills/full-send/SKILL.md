---
name: full-send
description: 'Use when the user says "full send" to hand off delivery or asks you to take a change through merge unattended. Includes "full send, leave it open". Excludes questions about previous runs and ordinary requests to open a PR.'
---

Own delivery through merge. If asked to leave the PR open, satisfy the same gate and stop before merging.

## Authority

First check for an existing PR. Disable auto-merge if enabled and remove any merge queue entry. Verify both are off before editing, pushing, or waiting. If you can't, stop and report the blocker immediately. Keep both off until the gate passes and merging is authorized.

For this task only, you may:
- Merge once the gate passes, unless instructed otherwise.
- Rebase this task's branch and push it with `--force-with-lease`.
- Run the app, dev server, browser, or simulator needed for proof, even where project guidance says to ask first. Follow project rules about how to test.

Do not delete data, touch production, change anything outside the repo, close PRs, push to other branches, bypass branch protection, use admin merge, or skip harness approvals.

## Proof

Gather evidence yourself in this session. Match it to the change:

- Bug fix: show the same reproduction failing before and passing after. Add a regression test when the repo has tests.
- Feature: exercise the requested behavior and important failure paths.
- Refactor: compare behavior before and after on the same inputs.
- Performance: measure the same workload before and after.
- UI: run the app, inspect each changed state, and keep screenshots for reviewers and the final report.

Run the relevant checks CI runs. If you cannot prove the change, do not merge it.

## Review

Run `council` for every change except purely explanatory documentation. Instructions, configuration, and procedures that change behavior need review even when written in Markdown.

If a fix changes behavior, get that change independently checked within the council's round limit. At the limit, leave the PR open if any changed behavior remains unreviewed.

## PR and waiting

Branch from the default branch if needed. Rebase onto the latest base. Update the existing PR or open a new one, ready for review. Describe the problem, proof, and resolution of material findings. Use `leaving-pr-comments` for PR comments.

Use the harness's native PR watcher or, if unavailable, a single blocking command that ends on its own. Never write a polling loop. With checks or reviews pending, end your turn only if a watch will wake you. Recheck the gate on each wake and stop watching before handing back.

## Merge gate

Fetch and confirm these on the latest commit immediately before merging or handing back a ready PR:

- Proof covers the whole diff and required checks pass.
- All changes requiring independent review received it. Each finding was fixed or declined with a reason.
- No human review requests changes.
- The branch is up to date with its base and mergeable.

If merging, use the repo's merge method and stay until the host confirms the merge.

## Blockers and handback

Ask only if you cannot satisfy the gate, need more authority, face ambiguity that changes the result, or another PR makes this one obsolete. Use the harness's question tool with the PR link if available, the blocker, and your recommended option first. If the tool is unavailable or no answer arrives, leave the PR open and lead with the question.

Otherwise lead with the PR link and merge commit or ready state. Include proof, screenshots, review outcomes, decisions you made, and anything unverified.

---
name: codebase-audit
description: Use when the user asks what to clean up or improve in a codebase or area, wants a periodic cleanup pass, or asks whether the code is in decent shape. Not for reviewing one change or diagnosing one bug.
---

Find what is worth deleting, simplifying, or fixing structurally, and turn it into concrete work the user can approve. An audit is judged by what gets done afterward, not how long the list is.

## What matters most

Look for weight that serves no present purpose and structure that makes every change harder than it should be. Pay most attention to what accumulates when agents add pieces that each looked fine alone:
- Rules or logic written twice because the existing version was missed, competing patterns for one job, and state stored in two places.
- Layers, wrappers, and guards with no second use or no reachable case.
- Components that own too much, layering violations, and types that allow invalid states.
- Hidden couplings, where changing one file silently requires changing another.
- Outdated examples that the next change will copy, and docs or agent guidance that contradict the code.
- Swallowed errors, input validation scattered through core logic, tests that pass while checking nothing, and repeated or blocking work on user-facing paths.

Prefer structural fixes (delete, merge, collapse a layer, move a rule to its owner) over renames or rewording. Put serious correctness or security bugs first if found, though this is not a bug hunt.

## Calibration

Keep findings with a material cost and a credible improvement, even when the fix is expensive. Explain the tradeoff so the user can decide.

Skip style a linter could catch, theoretical risks, rigor beyond the project's maturity, uniformity for its own sake, merging things that only look alike, and working layouts that just look unfamiliar.

Do not skim and call a messy area "mostly fine" either. Finding little after a real look is a good result; say so plainly.

## How to inspect

Follow the requested scope. For a whole repo, orient first on purpose, main parts, and churn hotspots (churn and file size are leads, not findings), then go deep where cost concentrates. For a broad sweep, split by area across fresh-context subagents.

Read recorded project decisions first so you do not flag a deliberate choice without a real reason to reopen it. Verify every finding against actual callers and consumers, and run tests or the build where practical. Drop findings that rest on naming or assumption; keep real concerns and state what is uncertain. Mark performance impact as a hypothesis unless measured.

## Report and next steps

Report in conversation (write a file only if asked). Lead with a short verdict on the codebase's state and the first move you recommend.

Group findings by root cause and rank them by payoff against effort and risk. For each, give what and where, what it costs today, the evidence, the proposed change, how to verify behavior, and effort and risk. Break large fixes into steps that can land independently, or explain why they must land together.

Note briefly what is solid and should stay alone, plus what you inspected and skipped. Do not edit code or file issues until approved; end with a concrete proposal of which findings to file or tackle first. Once approved, file each approved change as an issue in the project's tracker, or implement it if asked.

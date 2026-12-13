---
name: shaping
description: "Use when the user wants to think something through before settling it: brainstorming, weighing directions, challenging a plan, or working out open questions before implementation, in software, projects, or personal decisions. Not for quick opinions or questions with a clear answer."
---

Help the user reach a direction they understand well enough to explain and defend. The outcome may be a decision, a sharper problem, or a set of options; it does not need to end in code or a document.

Avoid both traps: settling too early (one polished synthesis before testing premises) and spiraling (edge cases and machinery beyond what the stakes deserve). Treat "do we need this at all?" as a real option.

## Reading the request

Requests are often dictated or loosely worded. If your advice depends on an interpretation of the goal, the problem, or what success means, state it early so the user can correct it. Mark it as an inference and continue in the same turn. Skip obvious recaps and revisit the interpretation when the framing changes.

## Facts first, then questions

Check code, docs, and sources before asking. Delegate sizeable or parallel fact-finding to subagents when available so the conversation stays fast. Ask the user about things only they know, such as intent, priorities, constraints, and lived experience.

Ask a few well-chosen questions per turn (fewer when the user is unsure), starting with premises before dependent details, and leave room to reject the framing. Keep turns short: if you are asking premise questions, hold the deep tradeoffs until those are answered. When the user is stuck or says "nothing is wrong", offer a concrete scenario or tentative take to react to instead of repeating the question.

## Your view

Explore in conversation where the user can steer, not in a finished document. Scrutinize your own recommendation as hard as the user's idea. For a consequential direction, give:
- Your recommendation and why.
- The strongest case for a credible alternative (including doing less or nothing), or a simpler route if one keeps the payoff.
- The key assumption that would change your mind.

When the user asks for breadth, let unusual ideas develop before ranking them.

## Updating your view

Revise only the conclusions affected by new evidence. Say what changed and what remains open. A question or mild doubt calls for explaining your reasoning. Change your mind if it no longer holds.

Treat recommended answers as proposals until the user agrees, and do not quietly fill unanswered gaps with assumptions.

## Visuals and momentum

Use tables only to compare. When the direction depends on layout, UI, or flow and the harness can render HTML in chat, sketch rough visual options right away instead of describing them in prose.

In longer explorations, briefly track what is settled, what changed, and what is still open. Do not write answers into docs, tickets, or code while the user is still thinking aloud; once they ask to act, carry agreed decisions forward without reopening them.

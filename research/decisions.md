# Why the skills and guidance are the way they are

Read the matching section before changing a skill or global guidance. Each entry keeps the reason and the alternatives someone would plausibly propose again. Rewrite entries in place when a decision changes.

The full research sheets, sources, and test records that led here are in Git history: `git show e0757b9:research/<file>`.

## Limits of the evidence

- Usage counts come from one personal machine. Skills aimed at tickets, user requests, and pull requests are used on another machine that has never been checked. Low use here is not a reason to remove a skill.
- Most behavior tests ran one or two times per case. Treat them as hints. Scripted conversations especially cannot show how a long session goes.
- Real sessions have been the better source. Look there first when something seems wrong.

## The set as a whole

- One skill set serves every harness and model. Separate sets per vendor were retired because they drifted apart.
- Skills steer; they do not prescribe a workflow. Current models follow rigid procedures too literally.
- A skill has to change behavior. `diagnose` and `plan-work` were removed after small matched runs came out similar with and without them. `writing-for-agents` was removed because the real failure was what agents chose to record, which `project-context` covers.
- No meta-skill that picks other skills. The choice is clear from the request, and another layer needs its own upkeep.

## Descriptions

- State when to load the skill, not what it does. In one real session an agent skipped a review skill because its description already told it the action. In a small probe the trigger-only version loaded slightly more often.
- Skills started by a phrase stay visible to the model. Explicit-only skills hide their description, so "let's do a retro" in an ordinary message did nothing.
- Codex 0.176 and later list skills by name only. `omit_skill_descriptions = false` in `context/codex-config.toml` restores descriptions for about 1,300 tokens. Without it, none of the wording in a description reaches Codex.

## Global guidance

- It loads on every turn, so it holds only durable preferences. Anything needed sometimes belongs in a skill.
- Direct work is the default. "Delegate side work by default" was tried and dropped: agents delegated too often, and each handoff loses context and costs time.
- Keep model preferences in global guidance, by family without version pins, so skills stay portable. Separate preferences for orchestration and design leave the lead free to decide when delegation pays.
- No anti-flattery line in `context/AGENTS.md`: a comparison found no flattery to fix. `context/chat.md` has one, along with humor and swearing, because chat output does not reach colleagues.
- No standing "look for a much cheaper route" line. It was added and removed the same day without a test, because it overlapped other guidance. Bring it back if agents build heavy solutions without mentioning an obvious cheaper one.
- Agents use only the models their harness offers. In test runs both Opus and Astra searched the machine for other AI tools, during a council and once while writing copy, and one checked another tool's credentials file.
- The audio line exists because Codex keeps every clip an agent plays in its history as uncompressed audio. In December 2026 sessions in two projects compacted over and over (4 and 12 times within minutes) at roughly 65 to 90 MB of history, once with the token window less than half full. Each compaction trimmed to just under that size, so the next clip triggered another. The size limit is inferred from session logs, not documented. Ten minutes is about 40 MB at the 24 kHz mono WAV that OpenAI's Sound skill uses.
- Comment attribution is a global line, not a skill. It has to apply to every comment, comments went out without it when the skill did not load, and the line costs about what the skill's description did.

## shaping

- Its purpose is for the agent to understand the issue the way the user does before anyone builds. It sits between Matt Pocock's `grill-me` and an open discussion.
- It names two failures because fixing one tends to cause the other: settling early on a polished answer, and spiraling into detail beyond the stakes.
- Short rounds instead of `grill-me`'s "ask everything currently answerable". Rounds of one to three worked in real sessions, and long answers lost the thread.
- Agents tended to answer their own questions, let a recommended answer harden into a decision, and give in when asked "why?". The text covers each.
- Nothing is written down while the user thinks aloud, because early notes in tickets and glossaries had to be reversed.
- One agreement on the final understanding, but no confirmation round after every reading. Repeated confirmations were noise.
- Agreeing on the understanding does not start the work unless the work was already requested. Both reviewers of the December 2026 rewrite read an earlier wording as permission to code.
- It serves personal decisions as much as tickets, so the wording avoids assuming code.
- A "look for a much cheaper route" sentence showed no gain here. Adding "exercise abstract thinking" to a request made answers more surprising but longer and less practical, so it works better typed when wanted.

## council

- It covers ideas, decisions, and reviews, because it was used for all three and briefs kept needing "not a rating" added by hand.
- A review leaves files and the PR alone even when the agent wrote the change. The user may want an opinion before deciding whether to keep it.
- Ordinary councils favor other families for variety. For major changes and thorough reviews, a fresh reviewer from the lead’s family adds a useful independent pass without the implementation history. Switching providers alone adds no variety.
- A reviewer is stuck only after a long stretch without activity. Judging it by when the others finish would stop healthy ones: in one run the second reviewer took more than twice as long as the first.
- Reviewers are told not to load the skill. They used to read the organizer's instructions as their own.
- Round limits exist because reviewers keep finding edge cases and authors keep fixing them. Four rounds are allowed where a mistake reaches authorization, stored data, or concurrency. Severity is judged by the author, not the label.
- No numerical scores. They had no shared meaning and never decided anything.

## full-send

- It exists to grant authority for one task, and to say what that does not include.
- One independent reviewer is the default, and several for costly or large changes. A full council on every change was slow for small fixes, and no review would remove the only safeguard on an unattended merge.
- With one model family available, a fresh reviewer from it is enough for ordinary changes, so such machines are not blocked. Risky changes wait for the user.
- Checking for an existing PR and turning off auto-merge come first. A pending check can turn green while the agent is still gathering proof, so checking at the end is too late.
- Proof is matched to the change because a refactor has no failure to reproduce.
- It asks through the harness's question tool. A question in plain text looks like a finished thread.

## codebase-audit

- It is judged by what gets done afterward. Audits that ended in an HTML report and a menu of options were ignored; ones that ended in a concrete proposal became finished issues.
- It names both over-reporting and "mostly fine" after a skim.
- Folder layout alone is not a finding. The cost shows up as coupling, which is.
- No scores, quotas, health grades, or size thresholds. One audit framework reported that quotas led to invented findings.
- It is not a bug hunt. A focus on bugs or performance goes in the request.

## retro

- It reads the session record instead of memory. Retros from memory concluded "no rule needed" and changed nothing; ones that read the logs found repeated workarounds.
- Fixes prefer the environment, then a check that fails loudly, then prose. Guidance that was ignored once will be ignored again after rewording.
- It runs only on request. Automatic retros were rejected.

## project-context

- The file names (`PROJECT.md`, `ENGINEERING.md`, and so on) are a deliberate default so every project has the same shape. Templates were dropped because they encouraged bloated docs in new projects.
- No `docs/adr/` in new projects; projects that already keep decision records continue. Reasons live with the decision, in the document that owns the topic, and are rewritten in place. Chains of amendments were hard to follow.
- Progress notes, status, and dates kept leaking into lasting docs, so the skill names them.

## product-copy

- Added after the same complaints recurred across several projects. The examples come from real fixes.
- Project voice belongs in that project's design document. The skill covers only what goes wrong everywhere.

## frontend-design

- Vendored unchanged from Anthropic so other harnesses can use it. In December 2026 one Astra design was better liked without it. One case is not enough to drop it, since Opus falls back on default styles.

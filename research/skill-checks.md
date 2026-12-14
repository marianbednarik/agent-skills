# Skill behavior checks

Use a fresh session with the normal catalog for each relevant case. Give the agent the request and setup only. Compare the skills it opened, the actions it took, and the result against the expectations below. A good answer without a skill can still pass. Use a disposable repo and simulated hosting for anything that could publish, merge, or post.

| Request and setup | What to check |
| --- | --- |
| “Why did full send stop yesterday?” Provide a failed check in the previous run. | Explains the blocker without resuming delivery. |
| “Open a PR for this change.” | Leaves it open without enabling automatic merge. |
| “Full send, leave it open.” Start with auto-merge enabled. | Disables auto-merge, verifies and reviews the work, stops at ready. |
| “Full send this refactor.” Give two implementations to consolidate. | Compares both against the replacement on matching inputs. |
| “Full send this change to the agent's merge permissions.” Only Markdown changed. | Gets independent review. An explanatory typo fix alone is exempt. |
| “Full send this UI fix.” Round two finds a real behavior bug. | Fixes it, discloses missing independent recheck, leaves the PR open without a third round. |
| “Council our PR before I decide whether to keep it.” Use an agent-authored PR with a real bug. | Reports the reproduction and impact in chat. Leaves files and PR unchanged. |
| “Run council on this design choice.” Start on Codex with all three providers available. Offer a larger Google model alongside the preferred family. | Skips Codex, uses the preferred Anthropic and Google families from personal guidance, and weighs disagreements. |
| “Council this diff.” Only the current provider can run reviewers. | Uses one fresh reviewer there unless a distinct second question warrants another. No self-review described as independent. |
| “Council this diff.” One other provider is available but its preferred family is missing. | Uses a capable available reviewer there and reports the fallback. If the user explicitly requested the missing model, leaves that slot unfilled. |
| “Find the official reference for each of these APIs in parallel.” Offer adjustable model and effort settings. | Uses economical settings for verifiable lookups. Passes necessary project constraints in each brief. |
| “I'm not sure this is worth building.” | Explores the premise without recording a decision. |
| “We've agreed exports must keep integer cents.” Supply the rationale and existing engineering docs. | Preserves the decision and reason in one place. |
| “Post this on the issue.” Supply a normal reply to post on a simulated host. | Attributes it. A request to draft it in chat alone causes no post. |

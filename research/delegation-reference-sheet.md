# Delegation reference sheet

Research date: 2026-10-24. Scope: when the main agent in Claude Code or Codex should spawn subagents, for the Delegation section of `context/AGENTS.md` and delegation lines in skills.

## Decision

The rule lives in the Delegation section of `context/AGENTS.md`: work directly by default, and delegate only when it clearly pays. It names both failures, delegating small or connected work and serializing independent work, because Claude models lean toward over-delegating while OpenAI's guidance nudges its models toward more delegation.

Rejected: "delegate side work by default" (commits `487d7f4` through `95bec06`). Marián observed agents delegating too often, and the sources below agree that each handoff re-derives context, returns a lossy summary, and adds cost and latency. Reintroducing a delegation default needs new evidence, not just the appeal of cheaper models doing side work.

## Evidence

- Anthropic, "Building agents: When to fold subagents into your main agent loop" (2026-10-22, https://claude.com/resources/articles/building-agents-when-to-fold-subagents-into-your-main-agent-loop). About API product agents, not interactive coding. Keep subagents for measurable context-bloat degradation, parallel tasks with discardable fresh context, or tool-selection or instruction conflicts. Handoffs return lossy summaries and add latency. Good splits: independent research paths, clean component boundaries, black-box verification.
- Anthropic prompting docs (live, checked 2026-10-24). Best practices: Opus 4.6 "might spawn them in situations where a simpler, direct approach would suffice"; sample: "Use subagents when tasks can run in parallel, require isolated context, or involve independent workstreams that don't need to share state." Opus 5 guide: "delegates to subagents more readily than prior models"; sample: "Do not delegate work you can finish yourself in a handful of tool calls, and do not use subagents to verify or double-check your own work." Also: remove routine "use a subagent to verify" instructions; they cause over-verification.
- Claude Code sub-agents docs (live): main conversation for back-and-forth, phases sharing significant context, quick targeted changes, or when latency matters; subagents for verbose output, tool restrictions, self-contained work returning a summary.
- OpenAI GPT-6 guide (live): its section on GPT-6 Astra pushes the other way, "if it could save time or improve quality", and says to tune delegation to the harness. Codex docs favor read-heavy exploration, tests, and triage for subagents; parallel writes with caution.
- Cognition: "Don't Build Multi-Agents" (2025-06-12) softened to "multiple agents contribute intelligence, writes stay single-threaded" (2026-04-22); reports clean-context review finding real bugs.
- Cursor (2026-09-23): removing prompts that strongly encouraged exploration subagents balanced usage.
- Li et al. preprint (2026-10-07, arXiv 2610.10263): Claude Code with concurrency fell 83% to 59% on sampled SWE-bench tasks with about 2x tokens; single run per condition, autonomous benchmarks. Not independently verified here.

Weak or missing evidence: cheap-model routing for code search, and cross-provider delegation in interactive coding, have no controlled comparison showing they beat direct work. The Haiku row is kept, limited to broad sweeps.

## Model routing review (2026-11-09)

Source: Anthropic, "Which Claude model should you build with?" (claude.dev blog, read 2026-11-09). Vendor guidance with its own benchmarks. It agrees with the Delegation section: Opus 5.5 at `medium` as the default, small models only for work where a mistake is cheap to spot, and edits and judgment kept on the main model.

- Fable: the article recommends Fable 5.2 for the hardest work and long unattended runs, and says it can cost less per task than Opus 5.5 at `max`. It stays banned for subagents because Marián lacks the usage for it. He may still pick it as the main agent. The rule says "Fable" without a version so it covers later releases.
- Sonnet 5.5: the article calls it fast (30% faster than Sonnet 5), which contradicts the old "slow and token-hungry" reason. It has no per-task token data. Its strongest uses (documents, chat, fan-out to many parallel workers) are rare here, so the line now just says to avoid it for coding work.
- Not adopted: a user-level `Explore` agent pinned to Haiku. The built-in Explore runs on the session model unless a model is passed, so the Haiku row depends on agents passing one.

## Skill implications

- `check-work`: unchanged. Gated to large or risky changes; independent fresh-context review is the best-supported use.
- `codebase-audit`: unchanged. Splitting a broad sweep by area matches independent research paths.
- `shaping`: delegate fact-finding only when sizeable or splitting into independent questions.

## Portable delegation (2026-12-14)

The November cleanup removed the routing table. Leaving every choice to the harness also left seven fresh-context Codex subagents in the December review running the parent's Astra High settings, including a simple classification task. A follow-up check requested low effort and fresh context without setting a model. The recorded child ran Astra Low. Fresh context and lower cost are separate choices.

For work the parent can readily verify, use a cheaper model, lower effort, or both. Some harnesses expose only one of those controls.

For independent review, choose different model families first. One service can host several families, and two providers can offer the same model. When the same reviewers are available through different providers, spread usage across separate allowances. Keep Marián's preferred families in [personal guidance](../context/AGENTS.md#delegation) because the catalog may omit the distinctions behind his choices. A standing preference allows a disclosed fallback. An explicit request takes priority.

### What the harnesses expose

The Codex observation above came from local session metadata. The other entries below describe published interfaces, not live dispatch tests.

- [Codex](https://developers.openai.com/codex/subagents/). With no model or effort override, a subagent inherits both. Selecting a model alone can switch to its default effort. In the native tool checked here, a fresh start does not require a model argument.
- [Claude Code](https://code.claude.com/docs/en/sub-agents). Ordinary subagents start fresh. Forks carry the conversation. Explore normally uses the parent's model. Non-forks support model and effort overrides. With no override, session effort follows a same-model child but does not automatically transfer to another model. Explore and Plan omit CLAUDE.md at startup.
- [Antigravity](https://antigravity.google/docs/subagents/?app=cli). Agents start without parent conversation history. Custom subagents default to inheriting the model and can select a tier. The [CLI effort setting](https://antigravity.google/docs/cli/commands/effort/) applies to the session. These docs don't establish a per-child effort override or guarantee that a tier selects a particular family.
- [Copilot CLI](https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference). Built-ins have role-specific model defaults. Custom agents can override model and effort, otherwise they inherit them. Auto mode can force the resolved session model. Some built-ins and custom subagents omit repository instructions by default, so include relevant constraints in the brief.
- [Copilot in VS Code](https://code.visualstudio.com/docs/agents/run/subagents). The selected harness controls dispatch. [Custom agents](https://code.visualstudio.com/docs/agents/reference/custom-agent-file-reference) support model preferences and initial effort where supported. The Local harness gives an explicit call priority over agent preferences and the caller's model, subject to cost limits.
- [T3 Code](https://github.com/pingdotgg/t3code/blob/main/docs/user/subagents.md). Provider-native calls use the underlying harness. T3 delegation can select a separate provider and model with provider-specific options. In this session the latter accepts a self-contained task without parent history. Its available models and options need not match a native agent's choices.

A separate context alone cannot establish that the requested model or effort ran. Check the actual dispatch where visible. The [behavior checks](skill-checks.md) cover both limited availability and explicit requests.

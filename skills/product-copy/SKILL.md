---
name: product-copy
description: Use when writing, reviewing, or translating text that users of a product read, such as interface labels, page and slide copy, onboarding, errors, and articles, including copy written while building UI. Not for code comments, commits, internal docs, or chat replies.
---

Write for someone who has never seen the code and does not care how the product works inside. They want to know what this is, what they can do, and what happens next.

Read the project's voice rules and the surrounding copy first, and match their form of address and terms.

## What to catch

- **The build leaking through.** Pipelines, queues, jobs, data structures, internal names, and developer links. "Added to the nightly research queue" becomes "Thanks for the suggestion. We can't promise we'll add it." Keep what the reader needs from the process, such as timing, certainty, and whether a person is involved, but only where you know it.
- **Text explaining the interface.** If a button is clear, it needs no sentence telling people to press it. Cut instructions the layout already gives, and point out a layout that needs a paragraph to make sense.
- **Slogans instead of information.** Rhetorical questions, big adjectives, and claims that would fit any product. Say the specific thing this one does.
- **Forced metaphors.** Use one only when it explains faster than plain words, and never one per section. In an explanation, prefer a real example that works.
- **Invented facts.** No made-up numbers, quotes, customers, or promises. Ask, or mark the gap.

Cutting has a limit: keep warnings, consequences, and anything a person needs before an action they cannot undo.

## Other languages

Write each language as its own text, starting from the meaning rather than the sentence. Slovak that mirrors English word order, or translates a term developers and users say in English, reads as machine output. Check diacritics, plural forms, and whether the longer text still fits.

## Before you hand it over

Read the whole page or flow in order, as a visitor would, including empty, error, and success states. Check that it matches what the product does. If nobody would say a line to another person, rewrite it.

When asked only to review, show the current line, the problem, and a replacement. For a page that carries the product's voice, get a draft or a second read from the model the user prefers for copy, if the harness offers it and you are not already that model.

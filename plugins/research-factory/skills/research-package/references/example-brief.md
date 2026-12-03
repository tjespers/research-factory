# Research Brief — Thinking & Ideation Patterns for LLM-Assisted Brainstorming

> **What this is:** a worked example of the *research-brief* half of a Deep Research Deliverable — the artifact handed to the research engine. It covers only **what to find out**. It deliberately contains **no** output-format, structure, styling, or acceptance-checklist instructions: those are the *deliverable spec*, and for this same task they live in the matching scaffold [../assets/example-field-guide.md](../assets/example-field-guide.md). Keeping the two apart — so the research tool gathers and never typesets — is the whole point of the skill. Use this as the quality bar for Phase A: second-person framing, a one-sentence mission, hard scope boundaries, the questions that must be answered, and a sourcing demand.

---

## Your role

You are a research analyst. Your job is to investigate a body of established thinking, reasoning, critique, and ideation techniques and return verified findings with sources. The end reader is a technical practitioner (an engineer) who brainstorms and ideates heavily with the help of LLMs — primarily Claude — and wants to deliberately *trigger* these techniques during those conversations to improve the quality of his thinking.

This is a **research-and-synthesis task backed by real web sources**, not a from-memory essay. Use web search / deep research throughout. Verify origins and definitions against primary or reputable sources. Cite as you go.

## The mission, in one sentence

Catalogue, with fact-checked evidence, the "patterns" a person can invoke in an LLM conversation to sharpen brainstorming, planning, critique, and decision-making — establishing for each what it is, when to use it (and when not), where it came from, and the exact phrases that trigger it with Claude.

## Background & motivation (the reader's own words, paraphrased)

The reader has noticed that certain trigger words reliably shift Claude into more useful modes of thinking. Two examples he is already aware of:

1. **Red-teaming.** Asking Claude to red-team its *own* draft before presenting it surfaces edge cases, alternatives, and risks — and partially resolves them — so the final answer arrives as a multi-perspective response. He also asks Claude to red-team *his* ideas rather than accepting them at face value, to sharpen his own thinking.
2. **Steel-manning.** Claude sometimes adopts this on its own. The reader only partially understands it and currently suspects it is "the opposite" of red-teaming — something used to defend or strengthen an idea. **Part of your job is to correct or refine this understanding** (see the clarification requirement in research question 4).

Observing this made the reader realize there is probably a whole family of such patterns he is not yet aware of. A naive web search for "steel-manning" returned an overwhelming amount of material, so he wants a single curated, trustworthy body of findings instead.

## What "in scope" means (read carefully)

Include any technique that meets **both** of these tests:

- It is a recognized thinking / reasoning / ideation / critique / decision-making technique (whether it originates in critical thinking, design, psychology, business strategy, philosophy, or LLM prompting research).
- It can be **deliberately triggered inside an LLM conversation** (especially with Claude) to improve the reader's brainstorming, planning, critique, or decision quality.

Deliberately cover **two overlapping traditions** and flag where they converge:

- **Classic human thinking techniques** (e.g., steel-manning, pre-mortem, inversion, Six Thinking Hats, Socratic questioning).
- **LLM-native prompting techniques** that function as reasoning patterns (e.g., chain-of-thought, step-back prompting, tree-of-thoughts, self-consistency, ReAct, self-refine/reflexion).

Where a classic technique and an LLM technique are effectively the same move, say so explicitly rather than listing them as unrelated.

**Out of scope:** generic prompt-engineering hygiene unrelated to reasoning patterns (formatting, token limits, system-prompt mechanics), product/UI feature walkthroughs, and anything that cannot plausibly be invoked as a brainstorming move.

## Core research questions you must answer

1. What patterns exist in this category? Aim for breadth **and** quality — do not pad the list with near-duplicates or things that fail the in-scope test.
2. For each pattern: what is it called (plus common aliases), what does it actually do, when should it be used, when should it *not* be used, and what words/phrases/example sentences invoke it with Claude?
3. How do the patterns relate to one another, and how can they be **combined into workflows** (e.g., generate broadly, then critique, then synthesize)?
4. Specifically: **what is the precise relationship between red-teaming and steel-manning?** Are they opposites, complements, or something else? Correct the common misconception, explain correct usage of each, and recommend how to sequence them together.
5. Where did each pattern come from (origin / who coined it / canonical source)? This is required both for credibility and so the reader can fact-check.

## Suggested taxonomy and seed list (a starting point — expand and refine it)

Use the families below to organize the findings, but treat this as a **draft you must validate, refine, and extend**. Add patterns that belong and are missing; merge duplicates; drop anything that fails the in-scope test. The reader explicitly wants to discover patterns he does *not* already know, so prioritize good coverage over matching this list.

| Family | Example patterns to investigate (non-exhaustive) |
| --- | --- |
| Adversarial / critical | Red-teaming, devil's advocate, pre-mortem, inversion ("invert, always invert"), falsification ("how would we know this is wrong?"), failure-mode analysis, murder-boarding |
| Constructive / charitable | Steel-manning, principle of charity, "yes, and" (improv), angel's advocate |
| Divergent / generative | SCAMPER, lateral thinking, first-principles thinking, analogical reasoning, biomimicry, random-stimulus / provocation, morphological analysis, TRIZ |
| Convergent / structuring | Issue trees / MECE, decision matrices, prioritization frameworks (MoSCoW, weighted scoring), SWOT, affinity grouping |
| Perspective-shifting | Six Thinking Hats, role / persona adoption, stakeholder lenses, reframing, second-order thinking ("and then what?") |
| Reflective / meta | Socratic questioning, dialectic (thesis–antithesis–synthesis), Five Whys, self-critique / self-refine, chain-of-verification, rubber-duck reasoning |
| Decision-quality | Pre-mortem, outside view / base rates / reference-class forecasting, expected-value reasoning, cost-benefit |
| LLM-native reasoning prompts | Chain-of-thought, step-back prompting, tree-of-thoughts, self-consistency, ReAct, least-to-most, generated-knowledge prompting (flag overlaps with the families above) |

## Sourcing bar

Findings must be **fact-checkable**. For every non-obvious factual or attributional claim — especially origins, coiners, and definitions — capture the claim together with its source's **title + URL**. Favor primary and reputable secondary sources (original books/papers, the originator's own writing, established references) over content-farm summaries. If you cannot find a credible source for a claim, flag it as folk/uncertain rather than inventing an attribution.

---

> **Where the format requirements went:** everything about *how the final document must look* — the per-pattern field set, the master comparison table, the red-team-vs-steel-man section, the ToC/footnote/Mermaid rules, and the acceptance checklist — is intentionally absent here. It belongs to the deliverable spec ([../assets/example-field-guide.md](../assets/example-field-guide.md)) and is applied during the assembly pass, after the research run returns. This separation is what stops the research tool from typesetting the output into its own report shape.

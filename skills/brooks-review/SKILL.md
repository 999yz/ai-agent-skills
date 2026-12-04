---
name: brooks-review
description: "Review a PR, diff, or pasted code for maintainability risks, design smells and decay, reporting each finding as Symptom → Source → Consequence → Remedy and citing twelve classic engineering books. 触发：代码审查、看下这个 PR、这能合吗、这段代码有没有问题。不适用于从零写代码、语法提问，或没有代码上下文的泛泛讨论。"
metadata:
  opencode/slash: "true"
---

# Brooks-Lint — PR Review

## Setup

Read in order:

1. `../_shared/common.md` — Iron Law, Project Config, Report Template, Health Score
2. `../_shared/source-coverage.md` — book coverage, exceptions, tradeoffs
3. `../_shared/decay-risks.md` — symptom definitions and source attributions
4. `../_shared/test-decay-risks.md` — test risk definitions for the Quick Test Check
5. `pr-review-guide.md` (this directory) — the analysis process

## Process

**Scope:** if the user did not specify files or paste code, apply Auto Scope Detection
(`../_shared/common.md`) first.

1. Understand the review scope, then scan for each decay risk in the order specified (Steps 1–6 of the guide)
2. Run the Quick Test Check (Step 7 of the guide) — skip for docs-only or non-production changes
3. Apply the Iron Law to every finding
4. Output using the Report Template from common.md

**Mode line in report:** `PR Review`

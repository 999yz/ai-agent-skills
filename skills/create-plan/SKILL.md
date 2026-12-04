---
name: create-plan
description: Use when a user needs an evidence-based formal proposal, architecture recommendation, customer-facing plan, or verified proposal PDF from incomplete or complex requirements.
license: MIT
metadata:
  version: "2.0.0"
  author: "py-sit"
---

# Create Plan Router

## Purpose

Route formal-plan work to the narrowest specialist skill while preserving one
traceable package across discovery, research, authoring, and validation.

Do not expose private chain-of-thought. Record only concise artifacts that help
the user review a decision: confirmed facts, evidence, assumptions,
alternatives, decisions, risks, open questions, and verification results.

## Routing

Select exactly one primary specialist for the current turn:

| User intent | Primary skill | Stop condition |
| --- | --- | --- |
| Clarify an incomplete goal, scope, authority, or acceptance rule | `$clarify-plan-requirements` | The requested brief or next decision question is delivered |
| Research current options, GitHub projects, standards, or architecture choices | `$research-plan-options` | Evidence-backed comparison and recommendation are delivered |
| Write or update the formal proposal and create its PDF package | `$author-formal-plan` | Editable source, diagrams, PDF, and render evidence exist |
| Audit an existing plan package without rewriting it | `$validate-plan-package` | Defects and verification evidence are reported |

Use multiple specialists only when the user explicitly asks for an end-to-end
proposal. Run them in this order:

1. `$clarify-plan-requirements`
2. `$research-plan-options`
3. `$author-formal-plan`
4. `$validate-plan-package`

Host note: `$<name>` above refers to the specialist folder in this skill. To
load one, read `skills/<name>/SKILL.md` (relative to this directory) and follow
it; run any bundled script from this directory so `scripts/` and `shared/`
resolve. Sub-specialists are not separate registry entries in this host.

Do not silently advance into implementation or deployment. A formal proposal is
a decision artifact, not authorization to change code, production systems, or
data.

## Shared Contract

- Read the nearest project instructions before inspecting a repository.
- Inspect discoverable facts rather than asking the user for facts available in
  files, logs, runtime state, or referenced documents.
- Use current primary sources for changing technologies.
- Keep source and generated artifacts separate.
- Maintain `plan-manifest.yaml` and `source-register.yaml` in V2 workspaces.
- Preserve evidence IDs and decision IDs across stages.
- Never put credentials, private keys, raw secrets, or unnecessary local
  absolute paths into a proposal package.
- A completed Mermaid deliverable includes `.mmd`, `.svg`, `.png`, and `.pdf`.
- A full proposal is incomplete until every PDF page has been rendered and
  visually inspected.

## Compatibility

The repository root keeps the V1.1 standalone skill and CLI contract for
existing installations. New plugin installs use the skills under `skills/`.
V1.1 workspaces can be upgraded with:

```bash
./scripts/plan-run migrate_v11_workspace.py /absolute/path/to/workspace --apply
```

## Runtime

Bundled scripts must go through `./scripts/plan-run <script.py> [args]`. It pins
the interpreter to `.runtime/python/bin/python` and puts
`.runtime/mermaid/node_modules/.bin` (mmdc) on PATH, so Pillow / pypdf /
reportlab / playwright / markdown / mmdc all resolve without touching the host
Python.

Create that runtime once, from this directory:

```bash
python3 -m venv .runtime/python
./.runtime/python/bin/pip install -r scripts/requirements.txt -r scripts/requirements-v2.txt
npm install --prefix .runtime/mermaid @mermaid-js/mermaid-cli
./scripts/plan-run check_environment.py    # expect strict_failures=0
```

`bin/pdftoppm` is a stand-in for poppler for hosts that do not have it installed.
It shells out to PDFium (`pip install pypdfium2`) and supports the one
invocation `render_pdf_pages.py` makes (`-png -r <dpi> <pdf> <prefix>`). If real
poppler is available, put its directory earlier on PATH and this one is ignored.

## Installed specialists

- [author-formal-plan](skills/author-formal-plan/SKILL.md)
- [clarify-plan-requirements](skills/clarify-plan-requirements/SKILL.md)
- [research-plan-options](skills/research-plan-options/SKILL.md)
- [validate-plan-package](skills/validate-plan-package/SKILL.md)

Run bundled scripts from the create-plan directory.

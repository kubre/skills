---
name: council
description: Grade any work with an independent auditor from the other model family (Astra or Opus), verify its findings, and report one verdict. Use for reviews, audits, second opinions, or score loops ("until it scores N/10") on design, code, plans, or writing.
---

# Council

One auditor from the other model family reviews the brief on its own. You check every finding against the evidence and report one verdict. You do not grade your own work.

## Auditor

Pick the auditor from the model that runs this skill:
- **You are Opus:** the auditor is Astra, `gpt-6.3-astra`, medium reasoning, through `delegate_task`. Find the provider instance that serves it with `orchestrator_capabilities`.
- **You are Astra:** the auditor is Opus, `claude-opus-5-6`. In T3 Code, `delegate_task` on the Claude instance (find it with `orchestrator_capabilities`). Elsewhere, `claude -p --model claude-opus-5-6`.

If the auditor model is not available, say so; do not use another model. Start a new task every round. Later rounds check only the fixes and the findings from earlier rounds, unless the calling skill asks for full scores in every round.

## Brief

One brief per round (template: `references/brief.md`):
- What to review: exact files, commit, diff range, or screenshot names. Everything must be readable by the auditor.
- Rubric (`references/rubrics.md`) plus the repo's own rules from CLAUDE.md or AGENTS.md.
- The bar: a score, or "no defects".
- Fixed constraints the auditor must not challenge, each with a reason.
- From round 2: earlier findings, what changed, and what you declined and why.
- Return shape: scores, findings with evidence, yes or no against the bar, a word limit.

Keep it neutral. Do not give your conclusion or ask the auditor to confirm a theory.

**Hidden bar:** when the calling skill asks for it, write "Bar: not shared", omit the yes-or-no question, and apply the bar yourself.

## Verify

Auditors make confident mistakes. For each finding, open the evidence and mark it **confirmed**, **partly**, **false**, or **artefact** (caused by the test or capture setup). Act only on confirmed findings. For a bug, rate how often it happens and how bad it is (1-10 each); fix it only when the product is 20 or more, and list the others in the report. Decline a finding only with a reason, and carry that reason into the next brief.

## Report

A table of auditor, scores, and pass or fail. Then the confirmed findings; declined findings with reasons; false findings. Keep a score log in the task notes.

## Loop

Fix, re-check, run a new round with the history. Stop when the auditor passes the bar on the last code change, or when the round budget is spent. A wording or PR-body fix does not start a new round; fix it yourself.

**Round budget:** 3 rounds by default; 5 for security, data safety, auth, payments, or migrations. The user can set another number. A round is one brief, sent to the auditor.

When the budget is spent and the bar is not met, stop. Report the scores, the open confirmed findings, and what each would cost to fix. Do not start another round without the user's approval.

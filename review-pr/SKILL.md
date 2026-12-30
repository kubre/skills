---
name: review-pr
description: Review a pull request for blocking and non-blocking findings. Use when asked to review a PR or give a second opinion on one.
---

Review the PR against its base branch. Read the whole diff and the relevant surrounding code. Report all blocking and non-blocking findings by default; `--all` means the same. Mark non-blocking findings with `nit:`. Follow any narrower scope the user requests.

Check correctness, boundary and error cases, races, data loss, performance on paths that handle volume, unnecessary work, scope, abstractions, duplication, and readability. Apply the user's global rules for performance, type safety, repository patterns, professional naming, comments, and tests as review criteria. If `~/.agents/review-pr.local.md` exists, read it and apply its rules for the repository under review; it holds private rules that are not in this skill.

Screenshots. A visible UI change needs a before screenshot and an after screenshot in the PR description; a new screen needs only the after. If one is missing, report a blocking finding that names the change and the missing screenshot. Screenshots must be GitHub attachments, not files in the repository. If the PR commits its screenshots, report a blocking finding: ask the author to remove them and to attach them with `gh pr edit <number> --attach ./before.png --attach ./after.png` (GitHub CLI 2.99 or later). Images that the product uses, such as icons and logos, are not screenshots.

Look at the screenshots. Run `scripts/fetch-pr-images.sh <owner>/<repo> <number> <scratch directory>` from this skill's directory and open each file that it prints. Look at them as a designer who sees the screen for the first time, and say what that person would say. Examples: text that is cut or overlaps; rows that do not align; a state that has no sign, such as a green dot for an online agent and nothing for an offline agent; a screen that does not agree with the diff. Give the better design in one sentence. These findings are `nit:` unless the screen is broken or misleading. If you cannot open an image, say so in the review.

Safe fixes. Approve a PR limited to a simple security fix, an urgent fix or a fix needed to restore production health when the diff and available evidence show it is safe to ship, with no identified production risk or blocker. Urgency alone is insufficient. If safety is uncertain, apply the usual review rules. For qualifying fixes, give only non-blocking `nit:` suggestions, including for missing, misplaced or inaccessible screenshots. This overrides the screenshot rules above. Private repository rules still apply.

Verify each finding against the current PR head and file revision before you report it. State what is wrong, why it matters, and a concrete correction or a way to reproduce it. Drop findings you cannot support and style preferences without a stated rule or practical effect.

A review is read-only except for the GitHub review itself. Post the findings to GitHub as a PR review by default; do not ask first. Return findings only in chat when the user says not to post. Before you post, confirm the PR head is still the reviewed revision; if it moved, recheck the findings on the new head. When you post, add one inline comment per finding on the exact line. Group repeated instances of one defect in one comment and list the other locations. Keep each comment to a few plain sentences: the problem and the correction. Use plain English without greetings, praise, or a summary that repeats the comments.

When you submit a GitHub review, use the first rule that applies: request changes if any blocking finding remains; submit a comment review if you could not open a screenshot, unless the PR is a safe fix; otherwise approve. Do not treat checks you could not run as passed. If GitHub blocks the approval, report that limit.

Report findings, with comment links when posted, and identify unverified checks. Monitor the PR only when the user asks. In T3, call `watch_pull_request` and end the turn; do not poll. On new commits, review the changes since the last reviewed head and recheck affected findings. Stop watching when monitoring is complete or the PR is merged or closed.

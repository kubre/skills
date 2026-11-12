---
name: design-refinement
description: Refine the UI that one pull request adds or changes, so it looks calm, clear, and consistent with the rest of the app. Use when asked to polish a PR's screens, make a PR's UI look better, or fix complaints about fonts, alignment, spacing, radius, icons, hierarchy, or unhelpful cards and charts in a PR.
---

# Design refinement (PR scope)

Make the screens in one PR look finished and consistent with the app around them. Do not restyle the app.

## Scope

1. **PR:** a PR number, or the current branch. Rebase on origin main.
2. **Surfaces:** map each changed UI file to its route and states (main view, dialog, drawer, menu, empty, error, loading). This list is the scope.
3. **Neighbours:** one or two existing screens of the same kind in this app. They set consistency.
4. **References:** screenshots from the user of one or two products with the same kind of screen. They set quality. If the user gave none, ask once at the start, suggest two products, and continue with the content check while you wait. If the user has no references, grade without them and write in the PR that the scores are not compared with other products. Without references, auditors score too high.
5. **Widths:** desktop, light and dark. Phone only if the PR changes responsive code or the user asks.

## Rules

- Change only the diff's files and the components they own. Shared components, tokens, and the shell go under "Not included", unless the user approves.
- Use existing components and tokens.
- Keep the brand colour, logo, font, and product behaviour.
- Keep colour that has a meaning: brand, status, primary actions. A grayscale result is a regression.
- For charts, read the `dataviz` skill first.

## Grading

- **Categories:** typography, hierarchy, layout (spacing, alignment, density), colour and contrast, iconography, consistency, clarity (copy and affordance), states. The auditors score each category 1–10 for the before shots, the current shots, and each reference, in the same round. If no shot shows a category, the auditor writes "not assessed". Compare with a reference only in the categories that both show.
- **Score:** the lowest category, per auditor.
- **Bar:** 9 or more in every assessed category from every auditor, and higher than each reference in every shared category in the same round. Reference scores change between rounds, so compare inside one round only.
- **Measure first:** check what a program can measure (contrast ratios, font loading, sizes, and the layout values in `references/craft.md`: edges, centre lines, gaps, radii, control heights) with `preview_evaluate`. A measured defect goes into round 1 without an auditor. Auditors judge the rest.
- **Brief:** give the categories and shot names. Do not give the bar, the target, or earlier scores. Use the council's hidden-bar brief and apply the bar yourself.

## Loop

1. **Content:** for each new or changed card, do the content check in `references/craft.md` before any styling. For each new or changed string, do the copy check there. Remove what is not necessary before you style what stays.
2. **Before:** capture the PR head (`references/capture.md`) and prepare the references. Log the capture time.
3. **Baseline:** `council` grades the before, neighbour, and reference shots. The lowest categories and the top problems are round 1.
4. **Fix** the confirmed problems, worst first. Reshoot only what changed.
5. **Colour check:** put the full page before and after side by side. Primary actions must look like buttons, status colours must stay, light mode must not look washed out, and dark mode must not look muddy.
6. **Show** annotated before/after pairs in the thread after each round: a numbered marker on each change and one legend line per marker.
7. **Grade** with a new council round. Stop at the bar or at 3 rounds.

## Ship

Push to the same PR. PR body:
- Annotated before/after pairs and the changes in plain words.
- A table of auditor scores per round (lowest category; "not run" where an auditor did not run).
- The last round's table of this PR against each reference.
- Declined findings and owner decisions, each with a reason.
- "Not included" with reasons.

Then a code audit with `council`.

---
name: design-refinement
description: Refine the UI that one pull request adds or changes, so it looks calm, clear, and consistent with the rest of the app. Use when asked to polish a PR's screens, make a PR's UI look better, or fix complaints about fonts, radius, icons, hierarchy, or unhelpful cards and charts in a PR.
---

# Design refinement (PR scope)

Make the screens in one PR look finished and consistent with the app around them. Do not restyle the app.

## Scope

1. **PR:** a PR number, or the current branch. Rebase on origin main.
2. **Surfaces:** map each changed UI file to its route and states (main view, dialog, drawer, menu, empty, error, loading). This list is the scope.
3. **Neighbours:** one or two existing screens of the same kind. They set the standard.
4. **Widths:** desktop, light and dark. Phone only if the PR changes responsive code or the user asks.

## Rules

- Change only the diff's files and the components they own. Shared components, tokens, and the shell go under "Not included", unless the user approves.
- Use existing components and tokens.
- Keep the brand colour, logo, font, and product behaviour.
- For charts, read the `dataviz` skill first.

## Loop

1. **Content:** for each new or changed card, do the content check in `references/craft.md` before any styling.
2. **Before:** capture the PR head (`references/capture.md`). Log the capture time.
3. **Baseline:** `council` (design rubric) grades the before shots and the neighbour shots. Its top problems are round 1.
4. **Fix** the confirmed problems, worst first. Reshoot only what changed.
5. **Show** before/after pairs in the thread after each round.
6. **Grade** the pairs. Bar: 9/10 per surface, consistent with the neighbours, visibly better. Stop at the bar or at 3 rounds.

## Ship

Push to the same PR. PR body: before/after pairs, changes in plain words, "Not included" with reasons. Then a code audit with `council`.

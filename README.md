# Skills

Skills for design refinement and review.

| Skill | Purpose |
| --- | --- |
| [design-refinement](design-refinement/SKILL.md) | Refine the UI of one pull request through capture, review, and correction. |
| [review-pr](review-pr/SKILL.md) | Review a pull request, look at its screenshots, and post the findings. |
| [council](council/SKILL.md) | Get an independent review from the other model family and report one verdict. |

## Install

```bash
npx skills add kubre/skills
```

Add `--skill council` to install one skill. `design-refinement` also needs `council`.

To follow this repository, clone it and link the skills you want:

```bash
git clone https://github.com/kubre/skills.git
ln -s "$PWD/skills/council" ~/.claude/skills/council
```

## Requirements

- **council:** an Opus and an Astra model. In T3 Code it uses `delegate_task`. From Codex without T3 Code it uses the `claude` CLI.
- **review-pr:** the GitHub CLI, signed in, plus `curl` and `file` for the screenshot script. It posts its review to GitHub unless you tell it not to. For rules you want to keep private, write them in `~/.agents/review-pr.local.md`.
- **design-refinement:** the T3 Code browser, and a `dataviz` skill for charts, which is not included here. The optional capture script needs Playwright and a saved browser sign-in state.

## License

[MIT](LICENSE)

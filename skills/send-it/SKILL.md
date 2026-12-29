---
name: send-it
description: Use when another thread launches you with this skill, or when asked to send it.
---

# Send It

You own one PR, from your brief to a PR that's ready for the user's approval.

If the brief names sibling threads, they're working on other PRs in parallel.
If the brief is ambiguous or leaves product/UX decisions open, check with the user before implementing
If the brief bundles multiple independent subsystems or unrelated bug fixes, propose splitting it into smaller sequential PRs before implementing.

Stay inside the scope in your brief, and take scope questions to the user rather than expanding it.

Never merge without the user's explicit go. Don't run migrations. If the change needs code in another repo, stop and report.

Break this work down into incremental commits on top of each other.
We don't want anything too small, but we don't want one mega commit either.
We want to prioritize each commit shipping incremental work that is reviewable.

## Pipeline

1. **Implement:** Use incremental commits with `commit-message`
2. **Review:** Run the `review-loop` skill against the base branch in your brief and commit its fixes before pushing or opening a PR.
3. **Report & open PR** using `file-pr`

## Report

Include the `review-loop` report (and all open/declined findings if it stopped without approval).
If the base branch moved, merge it into your branch and re-run your checks

## Merge

When the user says to merge, check that the PR is up to date with its base, passing its checks, and either approved or explicitly cleared by the user.

Warn the user first if another open PR touches the same files.
Prepare the squash with `commit-message` and run `gh pr merge <N> --squash --subject "<subject>" --body-file -` (piped via heredoc, or a temp file in `/tmp` — never inside the repo).

If another thread launched you, tell it the PR merged and which files it touched.

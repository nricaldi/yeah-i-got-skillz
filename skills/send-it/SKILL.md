---
name: send-it
description: Use when another thread launches you with this skill, or when asked to send it.
---

# Send It

You own one PR, from your brief to a PR that's ready for the user's approval.

If your brief names sibling threads, they're working on other PRs in parallel.
If your brief/plan is ambiguous or leaves product/UX decisions open, check with the user before implementing

Stay inside the scope in your brief, and take scope questions to the user rather than expanding it.
Never merge without the user's explicit go. Don't run migrations. If the change needs code in another repo, stop and report.

Break this work down into incremental commits on top of each other.
We don't want anything too small, but we don't want one mega commit either.
We want to prioritize each commit shipping incremental work that is reviewable.

## Pipeline

1. **Implement:** Use incremental commits with `commit-message`
2. **Review:** Run the `review-loop` skill against the base branch in your brief and commit its fixes.
3. **Report & open PR** using `file-pr`

## Report

If the review loop stopped without approval: Report all findings.
If the base branch moved, merge it into your branch and re-run your checks

## Merge

When the user says to merge, check that the PR is still approved, up to date with its base and passing its checks.
Warn the user first if another open PR touches the same files.
Prepare the squash with `commit-message` and run `gh pr merge <N> --squash --subject "<subject>" --body-file -` (piped via heredoc, or a temp file in `/tmp` — never inside the repo).

If another thread launched you, tell it the PR merged and which files it touched.

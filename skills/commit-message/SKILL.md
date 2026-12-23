---
name: commit-message
description: Use when writing a commit message, squash merging, or asked for a squash message.
---

# Commit Message

Main's log says what changed compared to main, not how a branch got there.
Messages follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) plus the rules below.

## Branch commits

`type(scope): description`, written the same way as a squash bullet, so a good subject can become a bullet unchanged.
Add a body only when the subject can't explain the change.

## Squash messages

Everything below applies to squash merges into main

### Example

```
Refactor: Remove Cloud service (#389)

* refactor(staff): run status reports in the request instead of cloud service
* fix(payments): sync backend only after a payment save commits
* feat(staff): show busy states while reports and syncs run, and report completion or failure
* chore(deploy): remove the cloud service and cloud dependency
```

### Rules

- **Subject:** `<Type>: <Title> (#PR)`, squash subjects use Title Case, overriding Conventional Commits' lowercase subject
- **Bullets:** `* type(scope): description`, using Conventional Commits types. Write a lowercase, imperative description of the effect, not the mechanics, on one line.
- **No prose:** the bullets should explain the change. Add a short paragraph only when they can't.
- **Trailers:** deduplicated `Co-authored-by` lines, once at the very end. Use `---------` to separate body and co-authors if needed.

### Leave out branch history

Write the bullets from `git diff <base>...HEAD`, not from the commit list. A commit gets no bullet of its own if the code it changes doesn't exist on `<base>`.
That covers fixes to the branch's own bugs, review feedback, filled-in placeholders, reverts and wip commits. Fold it into the bullet it amends so that bullet describes the final state.
A bug a reader of main could have hit gets a `fix` bullet, even if the branch found it.

## Output

For a squash, give the title and body as separate code blocks so each can be pasted into GitHub's squash fields. Don't run the merge unless asked.

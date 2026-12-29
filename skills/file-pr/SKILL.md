---
name: file-pr
description: Use when the user asks to file, open, or create a PR, or to write / rewrite a PR description.
---

# File PR

Before filing, check whether a PR for this branch already exists; if so, update its title and description
Review the diff against the base to make sure it matches the goal.

## Title

The title becomes the squash subject so it follows the commit-message skill: `<Type>: <Title>`.
Prefer concise, human-readable title that explains why the change matters.

> ❌ Fix: Validate url param in compliance image views
>
> ✅ Fix: Stop install image uploads from fetching arbitrary URLs

## Opening

Open with one to three plain sentences: the problem, then the fix.
Write it for someone who hasn't seen the branch.

Don't lead with a list of changes, that comes later.

## Sections

Add a section only when it says something the opening and the diff don't.
Aim for a description a reviewer can read in a minute.

**What changed:**
Short bullets grouped by area, describing the effects rather than the mechanics and a before / after, when applicable.
Leave this out when the opening already covers it.

**Verification:**
State how you proved the change (reproducible command output, temporary test run before cleanup, scenario run, or before/after screenshots).
If nothing was run, say so. End with a `Not verified:` line with a list of what wasn't tested.

## End

End the description with `Created with <model> in <harness>.`, using the model name the harness reports.
Include models that planned, reviewed or wrote part of the change.
Before submission, check the title, description, quotes, and attachments for secrets and private details.

---
name: review-loop
description: Use when the user says review loop, or when another skill asks for one.
---

# Review Loop

Have other models review a change until it's approved. Keep fixes small and push back on scope creep. If review changes start to grow the diff meaningfully, stop and check with the user.

## Reviewers

- **Rounds:** gpt-6.2-sol (medium), for up to three rounds.
- **Final review:** gpt-6.3-astra (high), for one round.

Spawn a read-only review subagent using your harness's delegation tool — e.g. `delegate_task` with `role: "review"`
Run the repo's checks before each round.

## Brief

Compute `Base` with `git merge-base <base> HEAD` (merge the base branch in first if needed).

```
Review only. Do not edit, commit, push or start subagents.
Repo: <abs path>
Base: <sha> (git diff <sha>, plus untracked files)
Intent: <1-2 sentences>
Out of scope: <scope>
Checks: <results>

Find real bugs, broken callers and mismatches with the intent. Skip style unless it hides a bug. Favour the smallest fix.
Reply: VERDICT: APPROVE or CHANGES, then one line per finding:
S1 [blocker|should|nit] <file>:<line> <issue>. Fix: <suggestion>
```

For later rounds, send the same brief plus what you fixed or disputed, and ask the reviewer to mark each earlier finding as resolved or still open.

## Findings

Check each finding and its severity yourself.

- **Agree:** make the smallest fix.
- **Disagree:** reply with evidence: a `file:line`, a test, or command output.
- **Nit or out of scope:** decline it in one line.

## Finish

The change is approved when the final review leaves no open blocker or should-fix finding on the current diff.
If blockers or should-fix findings remain after three rounds or after the final review, stop and give both sides in two or three lines each.
Running out of rounds is not approval.

Report the number of rounds, and which findings you fixed and which you declined.

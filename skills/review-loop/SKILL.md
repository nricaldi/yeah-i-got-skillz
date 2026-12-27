---
name: review-loop
description: Use when the user says review loop, or when another skill asks for one.
---

# Review Loop

Have another model family review a change before shipping. Keep fixes small and push back on scope creep or contrived edge cases. If review fixes start to grow the diff meaningfully, stop and check with the user.

## Reviewers

Review with the opposite model family from the one implementing:

- **Coded with Antigravity / Gemini:**
  - **Rounds:** `gpt-6.2-sol` (medium), up to **5** rounds.
  - **Final review:** `gpt-6.3-astra` (medium; `high` only for high-risk changes like auth, money, data, or prod infra), **1** round max.
- **Coded with Codex / OpenAI:**
  - **Rounds:** `gemini-helium` (high), up to **5** rounds.
  - **Final review:** `gemini-4-neon` (high), **1** round max.

For small or low-risk changes (docs, copy, minor UI), cap at 2 rounds and skip the final review unless asked.

Spawn a read-only review subagent using your harness's delegation tool — e.g. `delegate_task` with `role: "review"`. Include the round counter in the task title (`Review [Sol 2/5]`, `Review [Astra 1/1]`).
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

Never exceed the round caps.

- **Rounds cap:** Only run the final review after the rounds reviewer returns `APPROVE`. If round 5 still returns `CHANGES`, stop and report — do not run the final review.
- **Final review cap:** Run the final reviewer **at most once**. Never spawn a follow-up, re-check, verification, or sign-off call on it unless the user explicitly asks.
- **If the final review returns `CHANGES`:** Apply small, clear fixes you agree with and re-run checks (leave big or risky findings unedited for the user), then **stop and report**. Do not re-review to confirm those fixes.
- **Approval:** A change is approved only when the final review returns `APPROVE` (or the rounds reviewer returns `APPROVE` when the final review is skipped). Running out of rounds — or fixing findings after the final review — is not approval.

Report the rounds run, approval status, what you fixed (noting any unreviewed post-final fixes), and any open or declined findings with both sides in two or three lines each.

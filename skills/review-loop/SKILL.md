---
name: review-loop
description: Use when the user says review loop, or when another skill asks for one.
---

# Review Loop

Have another model family review a change before shipping.
Keep fixes small and push back on scope creep or contrived edge cases.
If review fixes start to grow the diff meaningfully, stop and check with the user.

## Reviewers

Review with the opposite model family from the one implementing:

**Default** (up to 3 rounds, `medium`):
- Coded with Gemini -> `gpt-6.2-sol`
- Coded with OpenAI -> `gemini-helium`

**High-risk** (up to 5 rounds, `high`):
- Coded with Gemini -> `gpt-6.3-astra`
- Coded with OpenAI -> `gemini-4-neon`

High-risk changes include: auth, security, money, data, concurrency, or prod infra.

Stop rounds early if a round has only `nit` findings, or if your edits are only docs, comments, formatting, or deleting redundant tests.

Spawn one read-only review subagent at a time using your harness's delegation tool — e.g. `delegate_task` with `role: "review"`.
Include the round counter in the task title (`Review [Sol 1/3]`, `Review [Astra 1/5]`).

Check `git status --short` to keep unrelated changes out of scope.
Run the repo's checks before each round.
Do not push during the loop.

## Brief

Compute `Base` with `git merge-base <base> HEAD` (merge the base branch in first if needed).

```
Review only. Do not edit, commit, push or start subagents.
Repo: <abs path>
Base: <sha> (diff with `git diff <base> [-- <paths>]`, plus untracked files in `git status --short`)
Intent: <1-2 sentences>
Out of scope: <scope>
Checks: <results; note missing or pre-failing>

Read surrounding code. Find real bugs, broken callers, or mismatches with intent.
Skip style unless it hides a bug. Favor the smallest change.
Flag unneeded code, guards, or low-value tests (say whether to delete, trim, or fold).
Do not ask for tests on rare edge cases, UI polish, or nits.
Only ask for a test if you name the realistic regression and why existing checks miss it.

Severity: blocker (intent is broken), should (real bug callers will hit), nit (everything else).
Reply format:
VERDICT: APPROVE or CHANGES
S1 [blocker|should|nit] <file>:<line> <issue>. Fix: <suggestion>
```

For **follow-up rounds (2+)**, run another round only if a `blocker` or `should` is still open or behavior code changed.
Send the original brief, what you fixed or disputed (with evidence), and the diff since the last round (`git diff <prev_round_sha>..HEAD`).
Ask the reviewer to check **only open findings and changed code**, and mark each old ID `resolved` or `still open: <reason>`.

## Findings

Verify each finding and its severity yourself.
Rare edge cases, other paths, or bare "add a test" asks are nits no matter how they are labeled.

- **Agree:** make the smallest fix (prefer deleting or narrowing code over
  adding helpers, caches, or options), sweep sibling callsites for the same
  bug class in one pass, and prove it works. Keep a permanent test only if it
  clears the repo's testing bar.
- **Disagree:** reply with evidence: a `file:line`, a test, or command output.
- **Nit, out of scope, or rabbit hole:** decline it in one line (don't chase 4-5
  step synthetic repro chains or diff-growing plumbing).

Re-run checks and `git diff --shortstat <base>`.
If review changes start to grow the diff meaningfully, stop immediately and check with the user before doing more.

## Finish

Never exceed the round cap.

- **Approved:** The reviewer returned `APPROVE` (or the loop stopped early on nits/non-behavior edits), with no unreviewed behavior changes afterward.
- **Stuck or out of rounds:** Summarize both sides in 2-3 lines each and let
  the user decide. Hitting the round limit is not approval.

Report the rounds run, approval status, what you fixed (noting any unreviewed post-final fixes), and any open or declined findings with both sides in two or three lines each.

Do not suggest extra review rounds if only low-risk edge cases remain.

End the report with:
`Reviewed with review-loop: <N> rounds with <model display name>. Verdict: <approved|not approved>.`

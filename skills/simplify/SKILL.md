---
name: simplify
description: Use when asked to simplify a diff, branch, or recent changes.
---

# Simplify

Do a pass through and look for any simplification opportunities.
The goal is to result in net less code without changing intended behavior.

We want to avoid overdefensive validations that are already asserted ahead of time or result in acceptable errors downstream.
We want to avoid overly generalized functions or small one-time-use helpers.
We want to avoid tests that are redundant or not valuable enough.

List the proposed simplifications and wait for approval before editing.

There may be none. If so, just say so.

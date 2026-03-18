---
name: mvp-scope-2h
description: Use only at the start of a timed agent-project exam to shrink the prompt into a 2-hour MVP with explicit scope, non-goals, happy path, file tree, and time budget. Not for implementation details.
---

# MVP Scope 2H

## When To Use

Use this before writing code, right after reading the prompt.

Use it to:
- compress the task into a 2-hour deliverable
- identify the single main loop to build first
- reject tempting but non-essential features

## Expected Outputs

- a one-paragraph prompt summary
- chosen success criteria
- explicit MVP scope
- explicit non-goals
- a small target file tree
- a rough time split for the remaining session

## Workflow

1. Restate the prompt in plain language.
2. List what must be runnable to count as success.
3. Choose one main path only.
4. Convert everything else into non-goals unless the prompt explicitly requires it.
5. Sketch the smallest file tree that can support the main path.
6. Reserve time for tests and README before you code.

## Scope Questions

- What is the one user or system action that must work?
- What can be hard-coded, stubbed, or omitted safely?
- What infrastructure is unnecessary for a 2-hour exam?
- Which edge cases can be acknowledged instead of implemented?

## What Not To Do

- do not design a platform
- do not start with abstractions or extension points
- do not promise background jobs, admin panels, billing, or rich observability
- do not leave non-goals implicit

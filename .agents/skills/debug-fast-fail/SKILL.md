---
name: debug-fast-fail
description: Use only when the exam project fails to start, fails a key test, or returns the wrong contract. Prioritize the fastest evidence path to restore the main loop. Not for large refactors or speculative cleanup.
---

# Debug Fast Fail

## When To Use

Use this when the main path breaks and time pressure matters.

## Expected Outputs

- a short failure summary
- the smallest next diagnostic step
- the smallest fix that restores the main loop
- a note on whether more cleanup was intentionally skipped

## Debug Order

1. reproduce the failure once
2. identify whether it is startup, dependency, contract, or test related
3. inspect the narrowest relevant file or log
4. fix only what blocks the main loop
5. rerun the smallest meaningful check

## Failure Categories

- startup failure
- missing dependency or configuration
- invalid request or response shape
- adapter or upstream failure
- broken test expectation

## What Not To Do

- do not rewrite working code while debugging
- do not broaden the change set without evidence
- do not pause on cleanup that does not affect delivery

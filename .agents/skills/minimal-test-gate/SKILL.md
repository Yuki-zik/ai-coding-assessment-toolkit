---
name: minimal-test-gate
description: Use only after the main path exists to choose and implement 1-3 critical-path tests that prove the MVP closes the loop. Not for broad coverage goals, full E2E suites, or testing every edge case.
---

# Minimal Test Gate

## When To Use

Use this after the core path is implemented and before final handoff.

## Expected Outputs

- a tiny test plan
- 1-3 tests that prove the MVP works
- one short note about what is intentionally untested

## Default Test Selection

Pick only the highest-signal cases:

1. happy path
2. one key validation or failure path
3. one archetype-specific check if it proves real value

Examples:
- gateway/proxy: valid route, invalid request, upstream failure normalization
- tool agent: tool selection, invalid tool args
- retrieval: retrieval hit, empty or no-match response
- workflow: successful step sequence, early failure reporting

## Test Standard

- make tests small
- assert stable behavior, not implementation trivia
- stop once the main loop is credibly proven

## What Not To Do

- do not chase coverage numbers
- do not build a full browser suite unless the prompt depends on UI behavior
- do not add tests that duplicate the contract without adding confidence

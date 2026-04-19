# Testing Requirements

## Default Proof Target

In this repo, the default goal is to prove the main loop credibly, not to chase coverage theater.

Pick the highest-signal checks first:

1. happy path
2. one important validation or failure path
3. one archetype-specific proof only if it materially increases confidence

## Test-Driven Development

Preferred workflow:

1. define the proof target before implementation
2. write the smallest failing test when the stack supports it
3. implement the minimum change to pass
4. rerun the narrowest meaningful check
5. stop once the loop is credibly proven

If full TDD is too expensive for the task, still write down the exact verification method before coding.

## Bug Fixes

For bug fixes:

1. reproduce the bug first
2. add a regression test when practical
3. fix the implementation
4. rerun the regression proof

## Current Repo Support

- use `minimal-test-gate` to choose 1-3 critical-path checks
- use `debug-fast-fail` when verification is blocked by startup, build, or contract failures
- follow project-specific test expectations when the target repo already defines them

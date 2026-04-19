# Development Workflow

> This file extends [common/git-workflow.md](./git-workflow.md) with the feature workflow that should happen before git operations.

The current repo workflow is: research, scope, archetype, contract, minimal implementation, focused verification, then git.

## Feature Implementation Workflow

0. **Research & Reuse** _(mandatory before new implementation)_
   - Search the repo first for helpers, patterns, and tests.
   - Check official docs or primary references for version-sensitive behavior.
   - Prefer adapting a proven approach over writing net-new infrastructure.
   - Use battle-tested libraries when they clearly reduce risk and fit the current stack.

1. **Scope First**
   - Use `mvp-scope-2h` to compress the task into a realistic exam-sized target.
   - Identify success criteria, non-goals, and the one main loop that must work.
   - Keep the file tree small before touching implementation.

2. **Archetype And Contract**
   - Use `agent-archetype-select` to choose the narrowest fitting shape.
   - Use `agent-contract-first` to define entrypoint, input/output, state flow, and error behavior.
   - Keep boundaries explicit and deterministic.

3. **Implement The Smallest Loop**
   - Build the happy path first.
   - Validate input at system boundaries.
   - Avoid framework-building, plugin systems, or speculative abstractions.

4. **Verify With Minimum Proof**
   - Define the proof target before implementation whenever possible.
   - Use `minimal-test-gate` to choose 1-3 critical-path checks.
   - For bug fixes, reproduce first, then fix, then rerun the proof.
   - If blocked, switch to `debug-fast-fail` and recover the main loop with minimal diffs.

5. **Review And Handoff**
   - Run the smallest meaningful verification commands again after the last substantive change.
   - Update docs to match reality.
   - Use `judge-facing-readme` for final evidence-based handoff.
   - Follow [git-workflow.md](./git-workflow.md) for commit and PR hygiene.

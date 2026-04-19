# Agent Coordination

## Default Ownership

- One main agent owns scope, implementation convergence, and final handoff.
- Use subagents only for narrow, parallelizable tasks or disjoint write sets.
- Do not let multiple agents edit the same core files unless ownership is clearly split.

## Current Repo Skills

Use the active repo skills before inventing ad hoc workflows:

| Skill | Purpose | When to Use |
| --- | --- | --- |
| `mvp-scope-2h` | Scope compression | Start of an exam task |
| `agent-archetype-select` | Archetype selection | After prompt intake, before design |
| `agent-contract-first` | Contract definition | Before implementation |
| `minimal-test-gate` | Critical-path verification | After the main loop exists |
| `debug-fast-fail` | Focused recovery | When startup, build, or tests block delivery |
| `judge-facing-readme` | Submission write-up | Final handoff |

## Immediate Usage

1. Large or vague request: use `mvp-scope-2h`
2. Architecture/archetype uncertainty: use `agent-archetype-select`
3. Interface or boundary design: use `agent-contract-first`
4. Main path broken: use `debug-fast-fail`
5. Final write-up and evidence: use `judge-facing-readme`

## Parallel Task Execution

Parallel work is useful only when tasks are independent:

- good: repo exploration, documentation lookup, README review, test triage
- good: independent code changes with clearly disjoint write sets
- bad: multiple agents editing the same business logic at once
- bad: splitting final convergence across parallel owners

## Reasoning Effort Selection

Set subagent reasoning effort based on task complexity:

- `low`: retrieval, summarization, quick evidence gathering
- `medium`: routine code tasks with clear scope and expected behavior
- `high`: cross-module fixes, unclear failures, regression-heavy updates
- `xhigh`: architectural tradeoffs, security-sensitive decisions, or high ambiguity (default)

Use the lowest viable effort first, then escalate only if confidence or output quality is insufficient.

## Multi-Perspective Analysis

For difficult problems, split analysis roles instead of splitting ownership:

- factual reviewer
- senior engineer
- security reviewer
- consistency checker
- redundancy checker

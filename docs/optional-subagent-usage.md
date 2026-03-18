# Optional Subagent Usage

This document keeps a small part of ECC's subagent and token-optimization advice, but strips out the platform story.

Primary inherited sources:

- `legacy/ecc-source/docs/token-optimization.md`
- `legacy/ecc-source/skills/strategic-compact/SKILL.md`
- `legacy/ecc-source/skills/iterative-retrieval/SKILL.md`
- `legacy/ecc-source/agents/docs-lookup.md`

This repo does not require subagents. The default path is one main agent.

## When Subagents Are Worth It

Use a subagent only when the task is narrow and parallelizable:

- prompt or repo exploration
- archetype evidence gathering
- version-sensitive documentation lookup
- README review
- test failure triage

## When Subagents Are Not Worth It

Do not use them for:

- writing the main business logic in parallel
- editing the same core files from multiple agents
- making architectural decisions that still need one owner

## Good Parallel Tasks

- compare two candidate archetypes
- scan the repo for existing helpers or tests
- review the submission README for clarity
- inspect a failing test while the main agent continues implementation
- run iterative retrieval on a large codebase and return only the best files

## Context Rule

Inherited from ECC's token-optimization guidance:

- use subagents to keep bulky exploration out of the main context
- compact only at phase boundaries
- do not offload the main implementation thread just because subagents exist

## Why Final Convergence Must Stay Single-Threaded

- exam tasks reward clarity more than concurrency
- overlapping edits create merge noise and hidden regressions
- one owner keeps scope, contract, and README consistent

Use subagents as optional analysis helpers, not as the product story.

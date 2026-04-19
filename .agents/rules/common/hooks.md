# Workflow Checkpoints

This repo does not assume a single vendor-specific hook system. Treat these as workflow checkpoints that can be implemented in your editor, CI, or task loop.

## Checkpoint Types

- **Pre-change**: confirm scope, constraints, and the target files before editing
- **Post-edit**: run formatter, linter, type checks, or targeted tests for touched files
- **Pre-handoff**: rerun the smallest meaningful verification set and review the diff

## Permission Discipline

Use elevated or broad permissions sparingly:

- prefer narrow, well-defined commands
- do not disable safety checks just to move faster
- avoid destructive operations unless they are explicitly requested
- keep network and secret access limited to what the task actually needs

## Task Tracking

For multi-step work, keep an explicit task list:

- use the project-side `agent/tasks.md` when that workflow is enabled
- use a todo tool when the environment provides one
- keep steps outcome-oriented and small enough to verify

A good task list exposes:

- missing prerequisite work
- out-of-order execution
- unnecessary scope expansion
- misunderstood instructions

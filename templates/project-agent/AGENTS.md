# Agent Operations Guide

## Start-Of-Session Required Steps

1. Read only the latest window: `agent/tasks.md` active items and top 3-5 rows in `agent/timeline.md`
2. Summarize current state
3. Update tasks before major work
4. Split independent work into parallel subagent tasks when possible (disjoint write sets only)

Only read older timeline history or `agent/project.md` when the latest window is insufficient.

## Subagent Reasoning Effort

- `low`: lookup, summarization, evidence collection
- `medium`: routine implementation with clear acceptance criteria
- `high`: cross-module changes, hard bug isolation
- `xhigh`: architecture or security decisions with high uncertainty (default)

Use the lowest viable effort first, then escalate if needed.

## End-Of-Session Required Steps

1. Update tasks
2. Update timeline with a Motivation
3. Propose a Conventional Commits message

# Performance Optimization

## Model And Agent Selection

Use the smallest tool or model that can safely close the loop:

- smaller or cheaper workers: bounded side tasks, repo scans, simple drafting
- main model/agent: implementation ownership and integration
- higher reasoning modes: architectural decisions, ambiguous failures, tradeoff analysis

Do not spend premium reasoning budget on routine formatting or obvious mechanical edits.

## Context Management

Avoid pushing the main context window to the limit for:

- multi-file refactors
- long debugging sessions with repeated logs
- tasks that mix research, implementation, and review in one thread

Prefer context-light threads for:

- single-file edits
- isolated utility work
- documentation updates
- independent triage tasks

## Structured Reasoning

When the environment supports planning or higher-reasoning modes:

1. use planning for ambiguous or high-risk tasks
2. keep the immediate blocking work with the main agent
3. delegate only bounded side tasks
4. compact or summarize at phase boundaries rather than mid-implementation

## Build Troubleshooting

If build or test verification fails:

1. reproduce once
2. isolate the smallest failing surface
3. fix incrementally
4. rerun the narrowest meaningful verification
5. prefer `debug-fast-fail` style recovery over broad cleanup

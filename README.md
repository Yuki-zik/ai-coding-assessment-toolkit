# Agent Exam Harness

This repository is a minimal exam harness for 2-hour agent-project coding tasks.

It is not a plugin pack, a multi-IDE distribution, or a long-running agent platform. It is a small repo that helps an AI or human quickly choose scope, choose the right archetype, define a contract, build the main path, add a few key tests, and write a clear submission.

## What It Supports

The harness is intentionally scoped to four common exam archetypes:

1. `gateway / proxy / aggregator / BFF`
2. `tool-using assistant / function-calling agent`
3. `retrieval / knowledge assistant / lightweight RAG`
4. `workflow / planner-executor / task automation`

If a prompt drifts into multi-agent control planes, full RAG platforms, tenancy, billing, or complex orchestration, treat that as over-scope and cut it down.

## How To Start

1. Read `AGENTS.md`.
2. If your environment supports skills, use:
   - `.agents/skills/mvp-scope-2h/`
   - `.agents/skills/agent-archetype-select/`
   - `.agents/skills/agent-contract-first/`
3. If skills are unavailable, copy `prompts/exam-kickoff.txt` into your AI IDE.
4. Use `templates/task-plan.md` to define scope and `templates/api-contract-template.md` to lock the contract.
5. Implement the smallest runnable happy path.
6. Add 1-3 critical-path tests.
7. Write the final README using `templates/readme-outline.md`.
8. Run `./scripts/verify.sh`.

## How To Choose An Archetype

Use `docs/exam-archetypes.md` first.

- Choose `gateway / proxy / aggregator / BFF` when the task is mostly about routing, normalization, forwarding, shaping responses, or composing multiple sources.
- Choose `tool-using assistant` when the task is mostly about deciding which tool to call and returning a clean answer.
- Choose `retrieval assistant` when the task is mostly about fetching, ranking, and grounding answers from a small knowledge source.
- Choose `workflow agent` when the task is mostly about a short deterministic plan-execute-report loop.

If the prompt heavily mentions gateway, proxy, BFF, or aggregation, also read `docs/gateway-mvp-strategy.md`.

## Repo Map

```text
.
├── AGENTS.md
├── README.md
├── .agents/
│   └── skills/
│       ├── mvp-scope-2h/
│       ├── agent-archetype-select/
│       ├── agent-contract-first/
│       ├── minimal-test-gate/
│       ├── debug-fast-fail/
│       └── judge-facing-readme/
├── docs/
│   ├── exam-archetypes.md
│   ├── gateway-mvp-strategy.md
│   └── optional-subagent-usage.md
├── prompts/
│   └── exam-kickoff.txt
├── scripts/
│   └── verify.sh
└── templates/
    ├── task-plan.md
    ├── api-contract-template.md
    ├── readme-outline.md
    └── final-checklist.md
```

## Default Working Style

- Single main agent by default
- Minimal contract before implementation
- Minimal happy path before extensibility
- Few dependencies
- A small test gate instead of broad coverage theater
- README written for graders, not for marketing

Optional subagents are supported only as a light aid during analysis or review. They are not required to use this repo. See `docs/optional-subagent-usage.md`.

## What Was Deliberately Cut

This repo intentionally removes:
- cross-IDE distribution layers
- plugin manifests and install flows
- command catalogs
- hook systems
- large skill pools
- business and marketing docs
- platform and release-management narrative
- multi-language rules and framework encyclopedias

That content created noise for timed exam work and reduced trigger precision for AI assistants.

## Self-Check

Run the only official repo verification command:

```bash
./scripts/verify.sh
```

It checks that the minimal harness shape exists, that the skill surface stays small, and that legacy ECC surfaces are gone.

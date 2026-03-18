# Agent Exam Harness

This repository is an inheritance-based refactor of ECC for 2-hour agent-project coding exams.

It is not a fresh greenfield rewrite, and it is not the original broad ECC product surface either. The active path is a compressed exam harness built from ECC's existing planning, search-first, TDD, verification, security, debugging, and documentation methods. The recovered source corpus is preserved read-only in [legacy/ecc-source/](/Users/a-znk/code/ai-coding-assessment-toolkit/legacy/ecc-source), and the explicit migration matrix lives in [docs/migration-report.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/migration-report.md).

During an actual exam run, treat `legacy/ecc-source/` as archive material, not as the main path to follow.

## What This Repo Optimizes For

- higher delivery success in a 2-hour AI coding exam
- lower context noise for the main agent
- smaller skill surface with clearer trigger boundaries
- clearer grading evidence for both AI scorers and human reviewers
- reuse of ECC's real workflow experience instead of replacing it with brand-new generic text

## What It Supports

The active exam path is intentionally limited to four archetypes:

1. `gateway / proxy / aggregator / BFF`
2. `tool-using assistant / function-calling agent`
3. `retrieval / knowledge assistant / lightweight RAG`
4. `workflow / planner-executor / task automation`

If a prompt drifts into multi-agent control planes, full RAG platforms, tenancy, billing, or complex orchestration, cut it down. That is inherited directly from ECC's anti-overdesign discipline, not added as marketing language.

## Start Here

1. Read [AGENTS.md](/Users/a-znk/code/ai-coding-assessment-toolkit/AGENTS.md).
2. If skills are available, start with:
   - [.agents/skills/mvp-scope-2h/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/mvp-scope-2h/SKILL.md)
   - [.agents/skills/agent-archetype-select/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/agent-archetype-select/SKILL.md)
   - [.agents/skills/agent-contract-first/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/agent-contract-first/SKILL.md)
3. If skills are unavailable, paste [prompts/exam-kickoff.txt](/Users/a-znk/code/ai-coding-assessment-toolkit/prompts/exam-kickoff.txt) into your AI IDE.
4. Use [templates/task-plan.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/task-plan.md) to define scope and [templates/contract-template.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/contract-template.md) to lock the contract.
5. Implement the smallest runnable happy path.
6. Add 1-3 critical-path tests.
7. Write the final README using [templates/readme-outline.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/readme-outline.md).
8. Run `./scripts/verify.sh`.

## Why These Six Skills Exist

ECC originally spread this behavior across agents, commands, rules, and a large skill pool. The active path compresses that body of work into six exam-specific skills:

- `mvp-scope-2h`: planner + plan + search-first + context budgeting
- `agent-archetype-select`: architect + harness-construction + backend/API pattern triage
- `agent-contract-first`: architect + harness-construction + API/backend/security contract design
- `minimal-test-gate`: tdd-guide + tdd-workflow + verification-loop + review discipline
- `debug-fast-fail`: build-error-resolver + build-fix + verification-loop
- `judge-facing-readme`: doc-updater + update-docs + save-session + verify

Each skill carries its own `Source Lineage` section so the migration is inspectable.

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
│   ├── migration-report.md
│   └── optional-subagent-usage.md
├── legacy/
│   └── ecc-source/
├── prompts/
│   └── exam-kickoff.txt
├── scripts/
│   └── verify.sh
└── templates/
    ├── contract-template.md
    ├── final-checklist.md
    ├── readme-outline.md
    └── task-plan.md
```

## Working Style

- one main agent owns final convergence
- reuse-first before net-new implementation
- contract before broad implementation
- main happy path before extensibility
- small test gate instead of broad coverage theater
- README written for graders, not for release marketing

Optional subagents remain available as a light analysis aid only. See [docs/optional-subagent-usage.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/optional-subagent-usage.md).

## What Stays In The Archive

The active path deliberately excludes ECC's wide distribution and product surfaces, but the source body is preserved under [legacy/ecc-source/](/Users/a-znk/code/ai-coding-assessment-toolkit/legacy/ecc-source):

- cross-IDE distribution and install plumbing
- command catalogs and hook systems
- very large skill pools
- business, release, and marketing docs
- localization mirrors
- platform narratives around multi-harness parity

They were not discarded as worthless. They were archived because they reduce exam focus. See [docs/migration-report.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/migration-report.md) for the actual retain/archive decisions.

## Self-Check

Run the only official repo verification command:

```bash
./scripts/verify.sh
```

It checks the active exam path, the reduced skill count, lineage markers, the presence of the migration report, and the preserved ECC source corpus.

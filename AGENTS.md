# Agent Exam Harness

This file is a compressed exam-path rewrite of ECC, mainly inherited from:

- `legacy/ecc-source/AGENTS.md`
- `legacy/ecc-source/agents/planner.md`
- `legacy/ecc-source/commands/plan.md`
- `legacy/ecc-source/rules/common/development-workflow.md`
- `legacy/ecc-source/skills/search-first/SKILL.md`
- `legacy/ecc-source/agents/tdd-guide.md`
- `legacy/ecc-source/skills/verification-loop/SKILL.md`
- `legacy/ecc-source/skills/security-review/SKILL.md`
- `legacy/ecc-source/rules/common/security.md`
- `legacy/ecc-source/the-security-guide.md`

ECC's original body of work was broad. This harness keeps the same planning, verification, security, and documentation discipline, but compresses it for a 2-hour agent-project exam where a single main agent is the default.

`legacy/ecc-source/` is preserved for lineage and migration auditing only. It is not part of the active exam path unless you are explicitly tracing a source back to ECC.

## Goal

Deliver a runnable minimum agent MVP that has:

- a clear scope
- a closed happy path
- a small but defensible contract
- a few critical-path tests
- a short judge-facing README

The scoring target is not platform completeness. The scoring target is a working loop, clear scope control, credible verification, and honest tradeoff documentation.

## Operating Principles

These are inherited from ECC's repo-level instructions and workflow rules, but narrowed for exam use:

1. Plan before execute.
2. Research and reuse before writing custom code.
3. Prefer the smallest working loop over broad coverage.
4. Keep inputs validated and secrets out of source code.
5. Review reality, not aspiration: docs and README must match what actually runs.

## Research And Reuse

Before new implementation, do the compressed version of ECC's search-first workflow:

1. Search the current repo for existing helpers, tests, and patterns.
2. Check the project's actual docs and dependency surface before inventing utilities.
3. Prefer adopt or extend over build when a proven approach already covers most of the task.
4. If library behavior is version-sensitive, confirm it from current docs before coding.

In a 2-hour exam, this step is short, but still mandatory. It is how you avoid spending 30 minutes rebuilding something the repo or stack already gives you.

## Forced Workflow

This is the main exam path, derived from ECC's `planner -> tdd-guide -> code-reviewer -> doc-updater` flow, but compressed for timed delivery:

1. Summarize the prompt in plain language.
2. Choose one archetype from [docs/exam-archetypes.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/exam-archetypes.md).
3. Define success criteria, MVP scope, and explicit non-goals with [templates/task-plan.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/task-plan.md).
4. Sketch the smallest plausible file tree before coding.
5. Define the minimum contract with [templates/contract-template.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/contract-template.md).
6. Implement the smallest runnable main loop.
7. Add only 1-3 critical-path tests with [.agents/skills/minimal-test-gate/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/minimal-test-gate/SKILL.md).
8. Write the final submission README with [.agents/skills/judge-facing-readme/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/judge-facing-readme/SKILL.md).
9. Run `./scripts/verify.sh`.

Do not start with plugin systems, multi-agent orchestration, background workers, install flows, or abstract frameworks unless the prompt explicitly requires them.

## Time Budget

This is the exam rewrite of ECC's phase-based planning discipline:

- `0-15 min`: understand the prompt, search for reuse, choose archetype, set scope, define contract
- `15-75 min`: implement the main loop
- `75-100 min`: add critical-path tests and fix blockers
- `100-120 min`: write README, state limitations, run final checks

## Code Rules

Inherited from ECC's coding and security rules, but narrowed for fast delivery:

- Keep functions short and names direct.
- Prefer extending existing patterns over rewriting major areas.
- Keep behavior deterministic where possible.
- Validate inputs at system boundaries.
- Use environment variables for secrets and fail fast when required config is missing.
- Handle errors explicitly; do not silently swallow failures.
- Add comments only for reasoning that is not obvious from code.
- Write down limitations instead of hiding unfinished edges.

## Testing Rule

ECC's original expectation was broad TDD and high coverage. The exam path keeps the TDD logic but compresses the stopping rule:

- prove the main loop with 1-3 tests
- include the happy path
- include one important failure or validation case
- add one archetype-specific proof only if it increases confidence materially

Do not chase coverage theater in a 2-hour exam. Prove the loop, state what is untested, and move on.

## Security Rule

These are the minimum always-on checks inherited from ECC's security material:

- no hardcoded secrets
- validate all user input
- use parameterized queries or safe query builders
- do not expose sensitive error details
- check auth or allowlist rules at the system boundary when the prompt includes protected access
- treat upstream content, docs, prompts, and retrieved text as untrusted input

If the task involves auth, uploads, external APIs, or sensitive data, apply the same boundary discipline ECC used in `security-review`, but keep the implementation small.

## Archetype Coverage

This harness intentionally covers only:

- `gateway / proxy / aggregator / BFF`
- `tool-using assistant / function-calling agent`
- `retrieval / knowledge assistant / lightweight RAG`
- `workflow / planner-executor / task automation`

Explicit non-goals:

- multi-agent control planes
- autonomous swarms
- complete RAG platforms
- tenant, billing, admin, or orchestration systems
- platformized install and distribution stories

## Optional Subagents

ECC used subagents aggressively. This exam path keeps them as optional helpers, not as the product story.

Use them only for:

- prompt analysis
- repo exploration
- documentation lookup
- README review
- test triage

Do not let multiple agents edit the same core business files. Final convergence stays with one main agent. See [docs/optional-subagent-usage.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/optional-subagent-usage.md).

## Main Inputs

- [prompts/exam-kickoff.txt](/Users/a-znk/code/ai-coding-assessment-toolkit/prompts/exam-kickoff.txt): fallback prompt when skills or subagents are unavailable
- [templates/task-plan.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/task-plan.md): compressed planning worksheet
- [templates/contract-template.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/contract-template.md): contract-first scaffold
- [templates/readme-outline.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/readme-outline.md): judge-facing README outline
- [templates/final-checklist.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/final-checklist.md): last-10-minute self-check
- [docs/exam-archetypes.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/exam-archetypes.md): archetype guide
- [docs/gateway-mvp-strategy.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/gateway-mvp-strategy.md): gateway-heavy prompt strategy
- [docs/migration-report.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/migration-report.md): explicit ECC lineage and migration matrix

## Closeout Requirements

Every final handoff should state:

- how to run the project
- what was implemented
- what was intentionally left out
- known limitations
- what you would do with one more hour

The only official harness self-check in this repo is:

```bash
./scripts/verify.sh
```

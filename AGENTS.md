# Agent Exam Harness

This repository is a minimal enhancement system for 2-hour AI coding exams focused on agent-related projects.

## Goal

Deliver a runnable agent MVP that has:
- a clear scope
- a closed happy path
- a small but defensible contract
- a few critical-path tests
- a judge-friendly README

Default to one main agent. Optional subagents are allowed only for narrow analysis and review tasks.

## Default Strategy

- Prefer the smallest working loop over broad coverage.
- Prefer a clear happy path over edge-case completeness.
- Prefer few dependencies, little infrastructure, and direct code.
- Build the main agent loop or route loop first.
- Make it run before making it elegant.
- Write down non-goals explicitly instead of silently leaving holes.

## Forced Workflow

1. Summarize the prompt in your own words.
2. Choose one archetype from `docs/exam-archetypes.md`.
3. Define MVP scope and non-goals with `templates/task-plan.md`.
4. Sketch the target file tree before coding.
5. Define the minimal contract with `templates/api-contract-template.md`.
6. Implement the smallest runnable main path.
7. Add 1-3 critical-path tests with help from `.agents/skills/minimal-test-gate/`.
8. Write the final handoff README with help from `.agents/skills/judge-facing-readme/`.
9. Run `./scripts/verify.sh`.

Do not start with abstractions, plugin systems, background jobs, or multi-agent orchestration.

## Time Budget

- `0-15 min`: understand the prompt, choose the archetype, set scope, define contract
- `15-75 min`: implement the main loop
- `75-100 min`: add tests and fix breakages
- `100-120 min`: write README, state tradeoffs, run final checks

## Code Rules

- Avoid premature abstraction.
- Keep behavior deterministic when possible.
- Keep functions short and names direct.
- Add comments only for reasoning that is not obvious from code.
- Validate inputs at system boundaries.
- Use environment variables for secrets.
- Do not hide limitations; state them plainly.
- Do not turn a single-service task into a platform.

## Archetype Rule

This harness covers only these exam-friendly archetypes:
- `gateway / proxy / aggregator / BFF`
- `tool-using assistant / function-calling agent`
- `retrieval / knowledge assistant / lightweight RAG`
- `workflow / planner-executor / task automation`

Explicit non-goals:
- multi-agent control planes
- autonomous swarms
- full RAG platforms
- tenant, billing, admin, or orchestration systems

## Optional Subagents

Subagents are optional and low-salience.

Use them only for:
- prompt analysis
- repo exploration
- README review
- test triage

Do not let multiple agents write the same business files. Final code convergence must stay with one main agent.

See `docs/optional-subagent-usage.md`.

## Repo Inputs

- `prompts/exam-kickoff.txt`: fallback prompt when no skills or subagents are available
- `templates/task-plan.md`: scope and implementation planning
- `templates/api-contract-template.md`: contract-first scaffold
- `templates/readme-outline.md`: judge-facing README skeleton
- `templates/final-checklist.md`: last-10-minute self-check
- `docs/exam-archetypes.md`: archetype selection guide
- `docs/gateway-mvp-strategy.md`: special guidance for gateway-heavy prompts

## Closeout Requirements

Every final handoff should state:
- how to run the project
- what is implemented
- what was intentionally left out
- known limitations
- what you would do with one more hour

The only official harness self-check in this repo is:

```bash
./scripts/verify.sh
```

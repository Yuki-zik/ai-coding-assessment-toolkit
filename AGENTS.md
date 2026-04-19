# Agent Exam Harness

This file is a compressed exam-path rewrite of ECC, mainly inherited from:

- `legacy/ecc-source/AGENTS.md`
- `legacy/ecc-source/agents/planner.md`
- `legacy/ecc-source/commands/plan.md`
- `legacy/ecc-source/rules/common/development-workflow.md`
- `legacy/ecc-source/skills/search-first/SKILL.md`
- `legacy/ecc-source/agents/tdd-guide.md`
- `legacy/ecc-source/skills/tdd-workflow/SKILL.md`
- `legacy/ecc-source/skills/verification-loop/SKILL.md`
- `legacy/ecc-source/skills/ai-regression-testing/SKILL.md`
- `legacy/ecc-source/skills/eval-harness/SKILL.md`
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
3. Define the verification standard before implementation whenever you can.
4. Prefer the smallest working loop over broad coverage.
5. Keep inputs validated and secrets out of source code.
6. Review reality, not aspiration: docs and README must match what actually runs.

## Project-Side Agent Workflow

When you are working inside a real exam project, that **project directory** should maintain its own lightweight `agent/` folder.

This harness provides the workflow kit for that target project. Initialize the project-side docs with:

```bash
./scripts/init-project-agent-docs.sh /path/to/project
```

If you are already in the target project root, `.` is acceptable.

At the start and end of every session in the target project:

1. Ensure `<project-root>/agent/` exists by checking it or initializing it from this harness.
2. Use a context-efficient read first: read only active items in `<project-root>/agent/tasks.md` and newest 3-5 rows in `<project-root>/agent/timeline.md`, then summarize the current state before major work.
3. Confirm the request, produce a concise plan, and update `<project-root>/agent/tasks.md`.
4. For architecture changes or major workflow changes, list the plan and wait for explicit user approval.
5. Make the smallest necessary change. Prefer test-first, and for bug fixes write the regression test first unless the project truly cannot support it in time.
6. Before handoff, run applicable tests or lint, update `<project-root>/agent/timeline.md` with a `Motivation`, and produce a Conventional Commits style commit message.
7. At session end, update task status and add a brief reflection on the session outcome.

Required files inside the target project:

- `agent/project.md`
- `agent/tasks.md`
- `agent/timeline.md`
- `AGENTS.md` (in target project root)

Context budget rule for target projects:

- Do not load the full `agent/` history by default.
- Read `agent/project.md` or older timeline rows only when the latest window is insufficient or contradictory.
- Keep timeline newest-first so partial reads remain reliable.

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
6. Define the minimum acceptance test or minimum verification method before implementation.
7. Implement the smallest runnable main loop.
8. Add only 1-3 critical-path tests with [.agents/skills/minimal-test-gate/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/minimal-test-gate/SKILL.md).
9. Write the final submission README with [.agents/skills/judge-facing-readme/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/judge-facing-readme/SKILL.md).
10. Run `./scripts/verify.sh`.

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

ECC's original expectation was broad TDD and high coverage. The exam path keeps the TDD logic, regression discipline, and verification gates, but compresses the stopping rule:

- before implementation, define the minimum proof that will convince you the task works
- for new features, write or at least specify the smallest acceptance test or verification method first
- for bug fixes, reproduce the bug with a regression test first when the stack allows it, then fix, then rerun the proof
- prefer critical-path tests over broad coverage targets

- prove the main loop with 1-3 tests
- include the happy path
- include one important failure or validation case
- add one archetype-specific proof only if it increases confidence materially

Do not chase coverage theater in a 2-hour exam. Prove the loop, record what was tested, state what is untested and why, and move on.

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

When subagents are used, parallelize only independent sidecar work and set reasoning effort explicitly by task complexity:

- `low`: repo scan, docs lookup, evidence extraction
- `medium`: routine implementation with clear constraints
- `high`: cross-module bug fixes, ambiguous failures, regression-heavy updates
- `xhigh`: architecture and security tradeoff analysis (default)

Start with the lowest viable effort and escalate only when output quality or certainty is insufficient.

## Optional Prompt Skill

This harness now includes [.agents/skills/prompt-master/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/prompt-master/SKILL.md) as an optional sidecar skill imported from the external `prompt-master` repository.

Use it only when the task is about:

- writing a prompt for another AI tool
- rewriting a weak prompt
- adapting one prompt across Claude Code, Cursor, GPT, image tools, or workflow tools
- decomposing a vague prompt into a sharper one

Do not route normal exam implementation work through it. The default exam path is still: scope -> archetype -> contract -> minimal implementation -> tests -> README.

## Extracted Rule Layers

This harness now also includes [.agents/rules/](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/rules), extracted from ECC's original rule corpus and reshaped into the active repo layout.

- [.agents/rules/common/](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/rules/common) provides cross-language defaults.
- Language directories such as [.agents/rules/typescript/](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/rules/typescript) and [.agents/rules/python/](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/rules/python) extend the common layer.
- If a rule file conflicts with repo-level instructions or task-specific skills, repo/task instructions win.
- Use the rule layer as supplemental guidance, not as a reason to widen exam scope.

## Main Inputs

- [templates/project-agent/project.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/project-agent/project.md): target-project project snapshot template
- [templates/project-agent/tasks.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/project-agent/tasks.md): target-project task board template
- [templates/project-agent/timeline.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/project-agent/timeline.md): target-project newest-first session timeline template
- [templates/project-agent/AGENTS.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/project-agent/AGENTS.md): target-project root agent operations template
- [docs/project-agent-workflow.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/project-agent-workflow.md): how to apply the workflow inside the target project directory
- [prompts/exam-kickoff.txt](/Users/a-znk/code/ai-coding-assessment-toolkit/prompts/exam-kickoff.txt): fallback prompt when skills or subagents are unavailable
- [templates/task-plan.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/task-plan.md): compressed planning worksheet
- [templates/contract-template.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/contract-template.md): contract-first scaffold
- [templates/readme-outline.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/readme-outline.md): judge-facing README outline
- [templates/final-checklist.md](/Users/a-znk/code/ai-coding-assessment-toolkit/templates/final-checklist.md): last-10-minute self-check
- [docs/exam-archetypes.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/exam-archetypes.md): archetype guide
- [docs/gateway-mvp-strategy.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/gateway-mvp-strategy.md): gateway-heavy prompt strategy
- [docs/migration-report.md](/Users/a-znk/code/ai-coding-assessment-toolkit/docs/migration-report.md): explicit ECC lineage and migration matrix
- [.agents/skills/prompt-master/SKILL.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills/prompt-master/SKILL.md): optional external prompt-authoring skill for rewriting prompts to other AI tools
- [.agents/rules/README.md](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/rules/README.md): extracted rule layers organized into common and language-specific directories

## Closeout Requirements

Every final handoff should state:

- how to run the project
- what was tested and with which command or verification method
- which critical paths were covered
- what was implemented
- what was intentionally left out
- what was not tested and why
- known limitations
- what you would do with one more hour

The only official harness self-check in this repo is:

```bash
./scripts/init-project-agent-docs.sh /path/to/project
./scripts/verify.sh
```

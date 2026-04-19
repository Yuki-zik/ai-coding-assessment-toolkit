# Migration Report

This repository is now being reshaped as an inheritance-based refactor of ECC for 2-hour agent-project coding exams.

The original source corpus is preserved read-only in `legacy/ecc-source/`. The main path is being compressed, but the old body content is not being discarded first.

## Migration Principles

1. Content migration before structural cleanup
2. Extract, compress, merge, then rewrite
3. Keep source lineage visible for every new skill
4. Preserve the original ECC source corpus under `legacy/ecc-source/`
5. Archive broad product surfaces instead of pretending they never existed

## Matrix Summary

- Main inherited themes:
  - plan first
  - search first
  - TDD and verification
  - security at boundaries
  - minimal-diff debugging
  - contract-first design
  - reality-based documentation
- New exam-only additions:
  - strict 2-hour timebox
  - explicit archetype taxonomy for exam prompts
  - hard cap on test scope
  - grader-facing README shape

## Migration Matrix

| Original path | Original theme | Original value | Keep? | Retain method | Migration target | Migration notes | Archive/Delete reason |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `legacy/ecc-source/AGENTS.md` | Repo-wide operating model | High | Yes | Compressed rewrite | `AGENTS.md`, `README.md` | Carries forward plan/TDD/security/review stack and repo-level discipline | Not deleted; source preserved in `legacy/ecc-source/` |
| `legacy/ecc-source/agents/planner.md` | Requirements, phases, risks, success criteria | High | Yes | Merge + compress | `AGENTS.md`, `.agents/skills/mvp-scope-2h/SKILL.md`, `templates/task-plan.md` | Main source for planning flow and phase-shaped implementation | Source preserved |
| `legacy/ecc-source/commands/plan.md` | Plan-first interaction contract | High | Yes | Merge + compress | `AGENTS.md`, `prompts/exam-kickoff.txt`, `templates/task-plan.md` | Preserves requirement restatement and gated planning behavior | Source preserved |
| `legacy/ecc-source/rules/common/development-workflow.md` | Research -> plan -> TDD -> review loop | High | Yes | Direct extraction + compression | `AGENTS.md`, `README.md`, `prompts/exam-kickoff.txt`, `.agents/rules/common/development-workflow.md` | Becomes the backbone of the exam harness workflow and the extracted common rule layer | Source preserved |
| `legacy/ecc-source/skills/search-first/SKILL.md` | Search-first and adopt/extend/build decision matrix | High | Yes | Merge + compress | `AGENTS.md`, `templates/task-plan.md`, `prompts/exam-kickoff.txt` | Preserves repo-first and reuse-first behavior without keeping a separate search skill | Source preserved |
| `legacy/ecc-source/agents/tdd-guide.md` | RED/GREEN/REFACTOR and edge-case expectations | High | Yes | Merge + compress | `.agents/skills/minimal-test-gate/SKILL.md`, `AGENTS.md`, `templates/final-checklist.md` | Supplies the test-first rhythm and failure-path emphasis | Source preserved |
| `legacy/ecc-source/skills/tdd-workflow/SKILL.md` | User-journey-first TDD and test categories | High | Yes | Merge + compress | `.agents/skills/minimal-test-gate/SKILL.md`, `templates/final-checklist.md` | Adds behavior-first test framing and critical-path selection | Source preserved |
| `legacy/ecc-source/skills/verification-loop/SKILL.md` | Verification phases and readiness checks | High | Yes | Merge + compress | `AGENTS.md`, `.agents/skills/minimal-test-gate/SKILL.md`, `.agents/skills/debug-fast-fail/SKILL.md`, `templates/final-checklist.md` | Preserves structured post-change checks while dropping broad CI theater | Source preserved |
| `legacy/ecc-source/skills/ai-regression-testing/SKILL.md` | Regression tests for observed failures and environment drift | High | Yes | Merge + compress | `AGENTS.md`, `.agents/skills/minimal-test-gate/SKILL.md`, `docs/exam-usage-guide.md` | Adds the bug-fix default: reproduce first, then fix, then rerun | Source preserved |
| `legacy/ecc-source/skills/eval-harness/SKILL.md` | Define pass/fail criteria before implementation | Medium | Yes | Extract small concept | `AGENTS.md`, `.agents/skills/minimal-test-gate/SKILL.md`, `docs/exam-usage-guide.md` | Reused as “define the proof target first,” without adding a heavyweight eval system | Source preserved |
| `legacy/ecc-source/commands/verify.md` | Concise verification report format | High | Yes | Merge + compress | `.agents/skills/judge-facing-readme/SKILL.md`, `templates/readme-outline.md`, `scripts/verify.sh` | Provides the compact “what passed / what failed” reporting shape | Source preserved |
| `legacy/ecc-source/commands/quality-gate.md` | Quality gate checklist and remediation framing | Medium | Yes | Extract small concept | `templates/final-checklist.md`, `.agents/skills/judge-facing-readme/SKILL.md` | Preserved as a light submission gate, not as a separate command surface | Source preserved |
| `legacy/ecc-source/agents/code-reviewer.md` | Severity ordering and high-confidence review | High | Yes | Merge + compress | `.agents/skills/minimal-test-gate/SKILL.md`, `.agents/skills/judge-facing-readme/SKILL.md`, `templates/final-checklist.md` | Reused as “do not flood, prove signal, state risk clearly” guidance | Source preserved |
| `legacy/ecc-source/skills/security-review/SKILL.md` | Secrets, validation, SQL safety, auth, upload validation | High | Yes | Merge + compress | `AGENTS.md`, `.agents/skills/agent-contract-first/SKILL.md`, `docs/gateway-mvp-strategy.md`, `templates/contract-template.md` | Main practical security source for exam boundary design | Source preserved |
| `legacy/ecc-source/rules/common/security.md` | Short mandatory security guardrails | High | Yes | Direct extraction + compression | `AGENTS.md`, `templates/final-checklist.md`, `.agents/rules/common/security.md` | Supplies short always-on rules for the exam main path and the extracted common rule layer | Source preserved |
| `legacy/ecc-source/agents/build-error-resolver.md` | Minimal-diff build and type fix loop | High | Yes | Merge + compress | `.agents/skills/debug-fast-fail/SKILL.md` | Core source for “fix only what blocks the main loop” | Source preserved |
| `legacy/ecc-source/commands/build-fix.md` | Detect stack, group errors, fix one at a time | High | Yes | Merge + compress | `.agents/skills/debug-fast-fail/SKILL.md` | Supplies stack detection and one-error-at-a-time repair loop | Source preserved |
| `legacy/ecc-source/skills/continuous-agent-loop/SKILL.md` | Recovery by reducing scope to failing unit | Medium | Yes | Extract small concept | `.agents/skills/debug-fast-fail/SKILL.md` | Reused only for recovery/triage language, not for autonomous loops | Source preserved |
| `legacy/ecc-source/agents/architect.md` | Tradeoffs, contracts, data flow, anti-patterns | High | Yes | Merge + compress | `.agents/skills/agent-archetype-select/SKILL.md`, `.agents/skills/agent-contract-first/SKILL.md`, `docs/exam-archetypes.md` | Supplies contract and anti-overdesign reasoning | Source preserved |
| `legacy/ecc-source/skills/agent-harness-construction/SKILL.md` | Narrow action space, stable tool I/O, deterministic outputs | High | Yes | Merge + compress | `.agents/skills/agent-archetype-select/SKILL.md`, `.agents/skills/agent-contract-first/SKILL.md`, `docs/exam-archetypes.md`, `docs/gateway-mvp-strategy.md` | Strong source for single-loop, narrow-contract thinking | Source preserved |
| `legacy/ecc-source/skills/backend-patterns/SKILL.md` | Middleware, service/repository, validation | High | Yes | Merge + compress | `.agents/skills/agent-contract-first/SKILL.md`, `docs/gateway-mvp-strategy.md`, `templates/contract-template.md` | Reused where gateway/BFF prompts need minimal backend structure | Source preserved |
| `legacy/ecc-source/skills/api-design/SKILL.md` | Response envelopes, status codes, error shapes | High | Yes | Merge + compress | `.agents/skills/agent-contract-first/SKILL.md`, `docs/gateway-mvp-strategy.md`, `templates/contract-template.md` | Main source for stable response/error contract language | Source preserved |
| `legacy/ecc-source/skills/iterative-retrieval/SKILL.md` | Progressive retrieval/refinement loop | Medium | Yes | Merge + compress | `docs/exam-archetypes.md`, `docs/optional-subagent-usage.md`, `prompts/exam-kickoff.txt` | Supports retrieval archetype and low-salience subagent usage | Source preserved |
| `legacy/ecc-source/agents/docs-lookup.md` | Use current docs for version-sensitive APIs | Medium | Yes | Extract concept | `docs/exam-archetypes.md`, `prompts/exam-kickoff.txt` | Reused as “use current docs for library-sensitive tasks,” not as a retained standalone agent | Source preserved |
| `legacy/ecc-source/skills/documentation-lookup/SKILL.md` | Context7-based documentation lookup | Medium | Yes | Extract concept | `docs/exam-archetypes.md`, `prompts/exam-kickoff.txt` | Supports retrieval/tooling archetype without adding a seventh skill | Source preserved |
| `legacy/ecc-source/agents/doc-updater.md` | Docs must match reality, derive from source of truth | High | Yes | Merge + compress | `.agents/skills/judge-facing-readme/SKILL.md`, `templates/readme-outline.md`, `README.md` | Main source for judge-facing documentation discipline | Source preserved |
| `legacy/ecc-source/commands/update-docs.md` | Generate run/verify docs from real commands and env | Medium | Yes | Merge + compress | `.agents/skills/judge-facing-readme/SKILL.md`, `templates/readme-outline.md` | Supplies “run instructions must reflect reality” guidance | Source preserved |
| `legacy/ecc-source/commands/save-session.md` | What worked, what failed, next step, blockers | High | Yes | Merge + compress | `.agents/skills/judge-facing-readme/SKILL.md`, `templates/readme-outline.md` | Reused for README sections that state evidence, limitations, and next hour | Source preserved |
| `legacy/ecc-source/docs/COMMAND-AGENT-MAP.md` | Structural map of commands to roles/skills | Medium | Yes | Extract small summary | `README.md`, `docs/migration-report.md` | Helps explain how ECC primitives collapsed into the new main path | Source preserved |
| `legacy/ecc-source/docs/token-optimization.md` | Strategic compaction and optional subagent economics | Medium | Yes | Merge + compress | `.agents/skills/mvp-scope-2h/SKILL.md`, `docs/optional-subagent-usage.md` | Reused only for phase-boundary context management and low-salience subagent rules | Source preserved |
| `legacy/ecc-source/skills/strategic-compact/SKILL.md` | Phase-boundary compaction | Medium | Yes | Extract small concept | `.agents/skills/mvp-scope-2h/SKILL.md`, `docs/optional-subagent-usage.md` | Supports explicit phase boundaries, not a separate skill | Source preserved |
| `legacy/ecc-source/the-security-guide.md` | Minimize attack surface and distrust foreign content | Medium | Yes | Extract small concept | `AGENTS.md`, `docs/gateway-mvp-strategy.md` | Contributes “reduce surface area” and “treat external content as untrusted” framing | Source preserved |
| `legacy/ecc-source/README.md` | Harness positioning and broad inventory | Medium | Partial | Compression + archive remainder | `README.md`, `docs/migration-report.md` | Keep harness framing, drop marketing and product-surface sprawl | Product marketing archived in source corpus |
| `legacy/ecc-source/commands/test-coverage.md` | Coverage-oriented test gap review | Medium | Partial | Extract narrow concept | `.agents/skills/minimal-test-gate/SKILL.md` | Kept only for “happy path plus one meaningful failure” prioritization, but not as a main-path coverage target | Broad coverage chasing conflicts with the 2-hour exam constraint |

## Active Exam Path Targets

| Active file | Main inherited sources |
| --- | --- |
| `AGENTS.md` | `AGENTS.md`, `planner.md`, `plan.md`, `development-workflow.md`, `search-first`, `verification-loop`, `security-review`, `the-security-guide.md` |
| `.agents/skills/mvp-scope-2h/SKILL.md` | `planner.md`, `plan.md`, `development-workflow.md`, `search-first`, `token-optimization.md`, `strategic-compact` |
| `.agents/skills/agent-archetype-select/SKILL.md` | `architect.md`, `agent-harness-construction`, `backend-patterns`, `api-design` |
| `.agents/skills/agent-contract-first/SKILL.md` | `architect.md`, `agent-harness-construction`, `api-design`, `backend-patterns`, `security-review` |
| `.agents/skills/minimal-test-gate/SKILL.md` | `tdd-guide.md`, `tdd-workflow`, `verification-loop`, `code-reviewer.md`, `tdd.md` |
| `.agents/skills/debug-fast-fail/SKILL.md` | `build-error-resolver.md`, `build-fix.md`, `verification-loop`, `continuous-agent-loop` |
| `.agents/skills/judge-facing-readme/SKILL.md` | `doc-updater.md`, `update-docs.md`, `save-session.md`, `verify.md`, `code-reviewer.md` |
| `.agents/rules/README.md` | `rules/README.md` |
| `.agents/rules/common/*` | `rules/common/*` |
| `docs/exam-archetypes.md` | `architect.md`, `agent-harness-construction`, `backend-patterns`, `api-design`, `iterative-retrieval`, `docs-lookup` |
| `docs/gateway-mvp-strategy.md` | `api-design`, `backend-patterns`, `security-review`, `agent-harness-construction`, `the-security-guide.md` |
| `docs/optional-subagent-usage.md` | `token-optimization.md`, `strategic-compact`, `iterative-retrieval`, `docs-lookup.md` |
| `templates/task-plan.md` | `planner.md`, `plan.md`, `search-first` |
| `templates/contract-template.md` | `architect.md`, `agent-harness-construction`, `api-design`, `backend-patterns`, `security-review` |
| `templates/readme-outline.md` | `doc-updater.md`, `update-docs.md`, `save-session.md`, `verify.md` |
| `templates/final-checklist.md` | `verification-loop`, `code-reviewer.md`, `security.md`, `tdd-guide.md` |
| `prompts/exam-kickoff.txt` | `plan.md`, `development-workflow.md`, `search-first`, `docs-lookup.md`, `verification-loop` |
| `legacy/ecc-source/docs/SELECTIVE-INSTALL-ARCHITECTURE.md` | Install and lifecycle architecture | Low for exam path | Archive | Archive only | `legacy/ecc-source/` | Useful source history, but not a main-path exam artifact | Archived because it over-specifies install plumbing |
| `legacy/ecc-source/docs/releases/` | Release notes and launch copy | Low | No main-path migration | Archive | `legacy/ecc-source/` | No direct exam value | Archived as product history |
| `legacy/ecc-source/docs/business/`, `SPONSORING.md`, `SPONSORS.md` | Sponsorship and business collateral | Low | No main-path migration | Archive | `legacy/ecc-source/` | Not useful for exam delivery | Archived as non-exam material |
| `legacy/ecc-source/docs/zh-CN`, `docs/zh-TW`, `docs/ja-JP`, `docs/ko-KR` | Translation mirrors | Low for main path | No main-path migration | Archive | `legacy/ecc-source/` | Valuable history, but duplicate and noisy for exam path | Archived as localized mirrors |
| `legacy/ecc-source/.claude`, `.cursor`, `.opencode`, `.codex`, `.claude-plugin` | Harness-specific mirrors and adapters | Low for main path | No main-path migration | Archive | `legacy/ecc-source/` | Preserved as source evidence, but excluded from the active exam path | Archived as legacy platform surfaces |
| `legacy/ecc-source/agents/` and `skills/` beyond the rows above | Broad domain-specific coverage | Mixed | Partial | Archive remainder | `legacy/ecc-source/` | Not deleted; only high-signal themes are migrated into the new six skills and docs | Archived because breadth hurts exam focus |

## New Content Added Because Legacy Was Not Enough

- The explicit four-archetype exam taxonomy:
  - `gateway / proxy / aggregator / BFF`
  - `tool-using assistant / function-calling agent`
  - `retrieval / knowledge assistant / lightweight RAG`
  - `workflow / planner-executor / task automation`
- The strict 2-hour timebox and minute-level pacing
- The hard cap of 1-3 critical-path tests instead of broad 80% coverage targets
- The grader-facing README shape:
  - what works
  - how to run
  - how to verify
  - known limitations
  - what was intentionally left out
  - what to do with one more hour

These were added because ECC had strong workflow content, but it was optimized for a broad harness product rather than a tightly scored timed exam.

## Testing Migration Notes

Testing is one of the places where the exam harness intentionally compresses, but does not discard, ECC's original discipline.

- Kept from ECC:
  - define the proof target early
  - RED -> GREEN -> REFACTOR thinking
  - regression tests for reproduced bugs
  - verification as a release gate
  - documentation must report real test evidence
- Intentionally not kept as a main-path rule:
  - broad coverage targets
  - heavyweight eval infrastructure
  - large multi-layer test pyramids for every prompt

The reason is exam economics, not disagreement with ECC. In a 2-hour task, the harness optimizes for a small number of high-signal tests that prove the critical path and one meaningful failure path.

## Archive Policy

- The original ECC source is intentionally preserved under `legacy/ecc-source/`.
- This refactor does not delete the recovered source corpus.
- Main-path noise is reduced by exclusion, not by pretending the old material had no value.

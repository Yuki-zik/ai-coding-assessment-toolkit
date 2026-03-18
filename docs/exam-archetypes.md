# Exam Archetypes

This document is the exam-path compression of ECC's architecture, harness-construction, backend, API, retrieval, and docs-lookup material.

Primary inherited sources:

- `legacy/ecc-source/agents/architect.md`
- `legacy/ecc-source/skills/agent-harness-construction/SKILL.md`
- `legacy/ecc-source/skills/backend-patterns/SKILL.md`
- `legacy/ecc-source/skills/api-design/SKILL.md`
- `legacy/ecc-source/skills/iterative-retrieval/SKILL.md`
- `legacy/ecc-source/agents/docs-lookup.md`
- `legacy/ecc-source/skills/documentation-lookup/SKILL.md`

This harness supports only four high-frequency agent-project archetypes. They share one reusable spine inherited from ECC's planner, architect, and verification flow:

1. summarize the prompt
2. choose the narrowest archetype that closes the loop
3. define MVP scope and non-goals
4. define the contract and stop conditions
5. build the smallest main loop
6. add 1-3 critical-path tests
7. write the final README from actual evidence

## 1. Gateway / Proxy / Aggregator / BFF

### Minimal Closed Loop

- accept one request
- validate and authorize it
- call one upstream service or a small set of adapters
- normalize the result
- return a stable response shape

### Non-Goals

- billing, tenancy, admin panels
- dynamic policy engines
- plugin marketplaces
- distributed orchestration

### Common Overdesign Traps

- building a generic adapter framework too early
- adding streaming, caching, and retries all at once
- mixing gateway, product UI, and platform control-plane concerns

### Reusable Structure

- one inbound handler
- one normalization layer
- one adapter boundary
- one error format

### Reuse Signals From ECC

- use API-style stable success and error shapes
- validate input at the entrypoint
- keep adapters explicit instead of hiding them behind a generic plugin layer

## 2. Tool-Using Assistant / Function-Calling Agent

### Minimal Closed Loop

- accept a user request
- choose one tool or a small fixed set of tools
- validate tool inputs
- call the tool
- return a grounded answer and basic trace or rationale if needed

### Non-Goals

- open-ended tool ecosystems
- planner trees and recursive execution
- autonomous long-running loops

### Common Overdesign Traps

- building a generalized agent framework
- adding memory, reflection, and scoring without prompt pressure
- inventing complex tool registries

### Reusable Structure

- request parser
- tool selector
- tool adapter
- response normalizer

### Reuse Signals From ECC

- use fixed tool names and narrow input schemas
- return deterministic tool outputs
- include explicit failure behavior instead of vague recovery text

## 3. Retrieval / Knowledge Assistant / Lightweight RAG

### Minimal Closed Loop

- accept a question
- query a small document set or retrieval source
- choose a few relevant chunks or records
- answer using retrieved context
- show empty or no-result behavior clearly

### Non-Goals

- full ingestion pipelines
- vector platform operations
- multi-tenant memory systems

### Common Overdesign Traps

- building ingestion, sync, and admin tooling
- over-optimizing ranking before the base loop works
- pretending a small lookup task needs a full RAG platform

### Reusable Structure

- retriever
- selector or ranker
- answer composer
- consistent citation or source metadata shape

### Reuse Signals From ECC

- start broad, refine retrieval only if the first pass is insufficient
- use current docs or primary sources when APIs or libraries are version-sensitive
- stop at "good enough" context instead of building a full retrieval platform

## 4. Workflow / Planner-Executor / Task Automation

### Minimal Closed Loop

- accept a task
- create a short deterministic plan
- execute each step in order
- record status
- return the final outcome or the first clear failure

### Non-Goals

- distributed queues
- long-running schedulers
- multi-agent execution graphs

### Common Overdesign Traps

- turning a short task runner into a workflow platform
- adding resumability, retries, and branching too early
- over-modeling state machines for a single exam prompt

### Reusable Structure

- planner
- executor
- state tracker
- reporter

### Reuse Signals From ECC

- keep the loop deterministic unless the prompt explicitly wants adaptive behavior
- return the first clear failure instead of masking it behind retries or orchestration
- track only the state needed to finish the exam task

## Shared Non-Goals

Across all four archetypes, explicitly avoid:

- platformized install or plugin systems
- multi-agent control planes
- large dynamic tool registries
- complete memory or ingestion stacks
- observability, billing, admin, or tenancy features unless the prompt directly requires them

## Common Overdesign Traps

- turning a single exam loop into a reusable framework
- keeping contracts vague until after implementation
- overloading the action space with too many tools or routes
- mixing "what could be useful later" with "what must work now"
- confusing retrieval, orchestration, and documentation lookup with the core product requirement

## What This Repo Excludes

These are intentionally outside scope for a 2-hour exam harness:

- multi-agent orchestration platforms
- autonomous swarms
- complete memory or RAG platforms
- tenant, billing, or admin systems
- complex observability and scheduling stacks

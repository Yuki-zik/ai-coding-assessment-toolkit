# Exam Archetypes

This harness supports only four high-frequency agent-project archetypes. They share one reusable spine:

1. summarize the prompt
2. choose the archetype
3. define MVP scope and non-goals
4. define the contract
5. build the smallest main loop
6. add 1-3 critical-path tests
7. write the final README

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

## What This Repo Excludes

These are intentionally outside scope for a 2-hour exam harness:

- multi-agent orchestration platforms
- autonomous swarms
- complete memory or RAG platforms
- tenant, billing, or admin systems
- complex observability and scheduling stacks

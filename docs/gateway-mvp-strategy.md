# Gateway MVP Strategy

Gateway-shaped prompts are common in agent-project exams. This guide keeps them small.

## How The Terms Relate

- `Proxy`: a thin forwarding layer that preserves most upstream behavior while enforcing a small set of request rules.
- `Gateway`: a stable internal API in front of one or more models, tools, or services.
- `Aggregator`: a gateway-style service that fans out to multiple sources, merges results, and returns one response.
- `BFF`: a client-facing shaping layer that adapts backend or gateway responses to a specific UI or consumer.

They overlap heavily in exams. Treat them as one family unless the prompt clearly requires something more specialized.

## Best 2-Hour Default Shape

Aim for:

- one inbound endpoint or handler
- one validation layer
- one auth or allowlist rule
- one upstream adapter, or at most two small adapters for aggregation
- one normalized response shape
- one error format
- one README section explaining tradeoffs

If the prompt is ambiguous, start with a gateway or proxy shape. Add aggregation or BFF logic only if the prompt clearly depends on it.

## Recommended Default Technical Route

- use the existing stack in the exam repo if one already exists
- prefer a single-process service
- prefer built-in HTTP clients or the smallest existing dependency
- keep adapters as plain functions
- persist nothing unless the prompt requires it
- keep configuration explicit and small

## Minimal Deliverables By Variant

### Proxy

- validate headers and body
- forward to one upstream
- return upstream data with minimal normalization

### Gateway

- accept a stable internal request
- route to one upstream model or tool service
- normalize the response shape

### Aggregator

- call 2-3 sources
- normalize results
- merge, dedupe, or rank them
- return source metadata

### BFF

- accept a client-specific request
- call one backend or gateway path
- shape a UI-ready response

## Common Overdesign Traps

- dynamic routing DSLs
- plugin systems
- complex retry and circuit-breaker stacks
- streaming plus caching plus aggregation in the same MVP
- generic SDK generation
- admin UIs and operational dashboards

## Minimal Test Set

Pick only the tests that prove the loop is real:

1. happy path request returns the normalized shape
2. invalid input or disallowed route fails cleanly
3. upstream failure returns the expected error shape

Add one more test only if aggregation or BFF shaping is the core value.

## README Tradeoff Language

Use plain language like:

- "This MVP supports one upstream route and a stable normalized response."
- "Caching, retries, streaming, and multi-tenant policy management were intentionally excluded to keep the exam scope tight."
- "If given more time, the next priority would be adapter hardening and broader route coverage."

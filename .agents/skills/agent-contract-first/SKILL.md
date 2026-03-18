---
name: agent-contract-first
description: Use only before implementation to define the minimum contract for an agent project: endpoint or interface, tool contract, input and output shapes, state flow, error handling, and assumptions. Not for abstract architecture design.
---

# Agent Contract First

## When To Use

Use this after archetype selection and before touching business logic.

## Expected Outputs

- one minimal contract document
- request and response shapes
- tool input and output rules, if tools exist
- state transitions or flow notes
- error cases worth handling in the MVP
- explicit assumptions

## Contract Checklist

- What entrypoint exists?
- What input fields are required?
- What output shape is stable enough for tests?
- What state is read, written, or ignored?
- What errors should return cleanly?
- What assumptions keep the implementation small?

## Default Bias

- keep one inbound interface
- keep one stable response shape
- keep state explicit and small
- normalize outputs early
- document missing pieces instead of inventing a full abstraction layer

## What Not To Do

- do not invent a generalized SDK
- do not define contracts for features outside the MVP
- do not add schema complexity that the prompt does not need

# Final Checklist

This checklist compresses ECC's verification, review, and security gates into a last-10-minute exam pass.

## Run

- [ ] The project starts with one clear command.
- [ ] The main happy path works end to end.

## Contract

- [ ] Input and output shapes are stable.
- [ ] The README matches the actual behavior.
- [ ] The contract does not imply features that were never built.

## Tests

- [ ] The minimum acceptance test or verification method was defined before implementation.
- [ ] Critical-path tests exist.
- [ ] For a bug fix, a regression test or explicit regression proof was added before the fix.
- [ ] The most important check was rerun after the final code change.
- [ ] Any intentionally missing test coverage is stated clearly.

## Security

- [ ] No hardcoded secrets remain.
- [ ] User input is validated at the system boundary.
- [ ] Sensitive error details are not exposed.

## Submission Quality

- [ ] Scope and non-goals are explicit.
- [ ] README or handoff states what was tested, which critical paths were covered, and what was not tested.
- [ ] Known limitations are written down.
- [ ] Optional or unfinished work is labeled clearly.
- [ ] No platform or marketing noise remains in the submission path.

## Harness Check

- [ ] `./scripts/verify.sh` passes.

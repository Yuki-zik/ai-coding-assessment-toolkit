# Rules

This directory extracts the original ECC rule corpus into the active repo layout.
It keeps the layered rule structure, but makes it available under `.agents/rules/`
instead of restoring the legacy root-level `rules/` surface.

## Structure

Rules are organized into a **common** layer plus **language-specific** directories:

```text
.agents/rules/
├── README.md
├── common/          # Cross-language defaults
│   ├── agents.md
│   ├── coding-style.md
│   ├── development-workflow.md
│   ├── git-workflow.md
│   ├── hooks.md
│   ├── patterns.md
│   ├── performance.md
│   ├── security.md
│   └── testing.md
├── cpp/
├── golang/
├── kotlin/
├── perl/
├── php/
├── python/
├── swift/
└── typescript/
```

- `common/` contains universal guidance that is meant to apply across stacks.
- Language directories extend `common/` with stack-specific tooling, patterns, and checks.
- The original relative links such as `../common/*.md` are preserved by keeping the same layered shape.

## How These Rules Fit The Current System

Use this priority order when guidance overlaps:

1. Repo-level instructions in [AGENTS.md](/Users/a-znk/code/ai-coding-assessment-toolkit/AGENTS.md)
2. Task-specific skills in [.agents/skills/](/Users/a-znk/code/ai-coding-assessment-toolkit/.agents/skills)
3. `.agents/rules/common/*`
4. `.agents/rules/<language>/*`

Inside the rule layer itself, **language-specific rules override common rules** when idioms differ.

## Usage

- Read `common/` first for baseline expectations.
- Add the language directory that matches the current project stack.
- Treat these rules as reusable guidance and checklists, not as permission to widen exam scope.
- When a project already defines its own conventions, follow the project first.

## Platform Notes

- The `common/` files have been adapted where the original ECC rules assumed legacy agent names or Claude-specific runtime behavior.
- Some language-specific files still preserve upstream tool examples. Read them as reference suggestions for editors, CI, or post-edit automation rather than as mandatory product features.
- This repo does **not** use a separate install script for rules. The rule corpus is versioned directly in Git.

## Rules vs Skills

- **Rules** define standards, conventions, and checklists that apply broadly.
- **Skills** provide narrower, task-driven workflows and operational guidance.

Rules tell you what good looks like. Skills tell you how to execute under time pressure.

## Adding A New Language

To add support for a new language:

1. Create `.agents/rules/<language>/`
2. Add the standard layered files:
   - `coding-style.md`
   - `testing.md`
   - `patterns.md`
   - `hooks.md`
   - `security.md`
3. Make each file extend its common counterpart with a relative link such as:
   ```md
   > This file extends [common/xxx.md](../common/xxx.md) with <Language> specific content.
   ```
4. Update [scripts/verify.sh](/Users/a-znk/code/ai-coding-assessment-toolkit/scripts/verify.sh) to include the new directory in rule checks.

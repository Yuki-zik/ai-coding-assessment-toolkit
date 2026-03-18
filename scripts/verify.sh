#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

required_paths=(
  "AGENTS.md"
  "README.md"
  "docs/migration-report.md"
  "legacy/ecc-source/AGENTS.md"
  ".agents/skills/mvp-scope-2h/SKILL.md"
  ".agents/skills/agent-archetype-select/SKILL.md"
  ".agents/skills/agent-contract-first/SKILL.md"
  ".agents/skills/minimal-test-gate/SKILL.md"
  ".agents/skills/debug-fast-fail/SKILL.md"
  ".agents/skills/judge-facing-readme/SKILL.md"
  "templates/task-plan.md"
  "templates/contract-template.md"
  "templates/readme-outline.md"
  "templates/final-checklist.md"
  "prompts/exam-kickoff.txt"
  "docs/exam-archetypes.md"
  "docs/gateway-mvp-strategy.md"
  "docs/optional-subagent-usage.md"
  "scripts/verify.sh"
)

legacy_paths=(
  "skills"
  "agents"
  "commands"
  "contexts"
  "examples"
  "hooks"
  "manifests"
  "mcp-configs"
  "plugins"
  "rules"
  "schemas"
  "tests"
  ".claude"
  ".claude-plugin"
  ".codex"
  ".cursor"
  ".opencode"
  ".github"
)

fail() {
  echo "verify: $1" >&2
  exit 1
}

for path in "${required_paths[@]}"; do
  [[ -e "$path" ]] || fail "missing required path: $path"
done

skill_count="$(find ".agents/skills" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')"
if (( skill_count < 5 || skill_count > 7 )); then
  fail "expected 5-7 skills under .agents/skills, found $skill_count"
fi

for path in "${legacy_paths[@]}"; do
  [[ ! -e "$path" ]] || fail "legacy path should not exist: $path"
done

while IFS= read -r skill_file; do
  grep -q '^## Source Lineage' "$skill_file" || fail "missing Source Lineage section: $skill_file"
done < <(find ".agents/skills" -mindepth 2 -maxdepth 2 -name 'SKILL.md' | sort)

echo "verify: required files present"
echo "verify: skill count = $skill_count"
echo "verify: skill source lineage present"
echo "verify: legacy ECC surfaces removed"
echo "verify: preserved ECC source corpus present"
echo "verify: PASS"

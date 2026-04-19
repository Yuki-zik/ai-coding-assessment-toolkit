#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

required_paths=(
  "AGENTS.md"
  "README.md"
  "docs/migration-report.md"
  "docs/project-agent-workflow.md"
  "legacy/ecc-source/AGENTS.md"
  ".agents/skills/mvp-scope-2h/SKILL.md"
  ".agents/skills/agent-archetype-select/SKILL.md"
  ".agents/skills/agent-contract-first/SKILL.md"
  ".agents/skills/minimal-test-gate/SKILL.md"
  ".agents/skills/debug-fast-fail/SKILL.md"
  ".agents/skills/judge-facing-readme/SKILL.md"
  ".agents/skills/prompt-master/SKILL.md"
  ".agents/skills/prompt-master/references/templates.md"
  ".agents/skills/prompt-master/references/patterns.md"
  ".agents/rules/README.md"
  "templates/task-plan.md"
  "templates/contract-template.md"
  "templates/project-agent/project.md"
  "templates/project-agent/tasks.md"
  "templates/project-agent/timeline.md"
  "templates/project-agent/AGENTS.md"
  "templates/readme-outline.md"
  "templates/final-checklist.md"
  "prompts/exam-kickoff.txt"
  "docs/exam-archetypes.md"
  "docs/gateway-mvp-strategy.md"
  "docs/optional-subagent-usage.md"
  "scripts/init-project-agent-docs.sh"
  "scripts/verify.sh"
)

legacy_paths=(
  "agent"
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

rule_common_paths=(
  ".agents/rules/common/agents.md"
  ".agents/rules/common/coding-style.md"
  ".agents/rules/common/development-workflow.md"
  ".agents/rules/common/git-workflow.md"
  ".agents/rules/common/hooks.md"
  ".agents/rules/common/patterns.md"
  ".agents/rules/common/performance.md"
  ".agents/rules/common/security.md"
  ".agents/rules/common/testing.md"
)

rule_language_dirs=(
  "cpp"
  "golang"
  "kotlin"
  "perl"
  "php"
  "python"
  "swift"
  "typescript"
)

for path in "${rule_common_paths[@]}"; do
  [[ -e "$path" ]] || fail "missing common rule path: $path"
done

for lang in "${rule_language_dirs[@]}"; do
  lang_dir=".agents/rules/$lang"
  [[ -d "$lang_dir" ]] || fail "missing language rule directory: $lang_dir"
  lang_rule_count="$(find "$lang_dir" -maxdepth 1 -type f -name '*.md' | wc -l | tr -d ' ')"
  (( lang_rule_count == 5 )) || fail "expected 5 rule files under $lang_dir, found $lang_rule_count"
done

for path in "${legacy_paths[@]}"; do
  [[ ! -e "$path" ]] || fail "legacy path should not exist: $path"
done

grep -q '^| Priority | Task | Status | Owner | Due |' "templates/project-agent/tasks.md" || fail "templates/project-agent/tasks.md missing required table header"
grep -q '^| Time | Event | Files | Motivation | Outcome |' "templates/project-agent/timeline.md" || fail "templates/project-agent/timeline.md missing required table header"

while IFS= read -r skill_file; do
  grep -q '^## Source Lineage' "$skill_file" || fail "missing Source Lineage section: $skill_file"
done < <(find ".agents/skills" -mindepth 2 -maxdepth 2 -name 'SKILL.md' | sort)

echo "verify: required files present"
echo "verify: project-agent workflow kit present"
echo "verify: skill count = $skill_count"
echo "verify: extracted rule layers present"
echo "verify: skill source lineage present"
echo "verify: legacy ECC surfaces removed"
echo "verify: preserved ECC source corpus present"
echo "verify: PASS"

#!/usr/bin/env bash
# Install the multi-agent workflow globally so it runs from any project repo.
# Symlinks the agents into ~/.claude/agents and the /workflow command into
# ~/.claude/commands. Source files stay in this repo (edit once, applies everywhere).
set -euo pipefail

WF="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_DST="$HOME/.claude/agents"
CMD_DST="$HOME/.claude/commands"

mkdir -p "$AGENTS_DST" "$CMD_DST"

for a in prd-writer designer coder reviewer tester; do
  ln -sf "$WF/.claude/agents/$a.md" "$AGENTS_DST/$a.md"
  echo "agent  -> $AGENTS_DST/$a.md"
done

# The /workflow command must point at THIS repo's playbook. Generate it from the
# repo path so a clone in a different location still works.
cat > "$CMD_DST/workflow.md" <<EOF
---
description: Run the multi-agent workflow as Orchestrator for a goal (reads the playbook from $WF).
---

You are about to act as the **Orchestrator** of the multi-agent workflow.

**Step 1 — load the playbook.** Read this file fully and follow it as your operating
instructions:

    $WF/CLAUDE.md

The specialist agents (\`prd-writer\`, \`designer\`, \`coder\`, \`reviewer\`, \`tester\`) are
installed globally and available via Claude Code's Agent tool. In Codex, use the same
agent prompt files with Codex sub-agents.

**Step 2 — set the two locations.**
- **Target repo (where code is built):** the current working directory where this command
  was invoked, *unless the user names a different path*. Confirm it before Stage 3.
- **Workflow root (definitions + specs):** \`$WF\`. Write each goal's
  \`projects/<slug>/spec.md\`, \`decision-log.md\`, and stage outputs **there**, copied from
  that repo's \`templates/\`.

**Step 3 — run the pipeline** described in the playbook, stopping at the human-in-the-loop
gates (GATE 1 PRD, GATE 2 design, GATE 3 acceptance).

The goal:

\$ARGUMENTS
EOF
echo "command -> $CMD_DST/workflow.md"

echo "Done. From any project repo: claude, then /workflow <goal>."

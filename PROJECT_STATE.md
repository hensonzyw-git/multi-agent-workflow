# Project State — Multi-Agent Workflow

Last updated: 2026-06-28

## Current Status

This repo defines a reusable human-gated multi-agent workflow. It is designed to work across Claude Code and Codex by making `spec.md` and `decision-log.md` the shared context between cold-start agents.

Recent local changes are making the workflow Codex-compatible: fixed local workflow root path, generalized "subagents" to "agents", added Codex usage notes, and strengthened the designer output contract to include reviewable HTML mockups and visual QA.

## Source Of Truth

- Workflow contract: `CLAUDE.md`
- User-facing overview: `README.md`
- Agent prompts: `.claude/agents/*.md`
- Templates: `templates/*.md`
- Long-term decisions: `docs/DECISIONS.md`
- Milestone log: `docs/PROJECT_LOG.md`
- Next-agent handoff: `docs/HANDOFF.md`

## Current Working Model

Each goal creates `projects/<slug>/` containing:

- `spec.md`
- `decision-log.md`
- stage outputs such as `prd.md`, `design.md`, `mockup.html`, `review.md`, and `test-results.md`

The target code repo remains separate from this workflow repo unless the spec explicitly says otherwise.

## Validation State

No automated tests were run for this context-sync update; this is documentation-only.

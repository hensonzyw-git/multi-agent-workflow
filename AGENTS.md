# AGENTS.md — Multi-Agent Workflow

Read `CLAUDE.md` first. It is the workflow contract for Claude Code and Codex.

## Source Of Truth

- Workflow contract: `CLAUDE.md`
- Current repo state: `PROJECT_STATE.md`
- Durable decisions: `docs/DECISIONS.md`
- Milestone log: `docs/PROJECT_LOG.md`
- Next-agent handoff: `docs/HANDOFF.md`
- Goal-level context: `projects/<slug>/spec.md` and `projects/<slug>/decision-log.md`

## Core Rule

Never let a downstream stage depend on conversation memory. If it is not in `spec.md`,
`decision-log.md`, or the target repo's context files, it does not exist.

## Closeout

When workflow behavior changes, update `PROJECT_STATE.md`, `docs/DECISIONS.md`,
`docs/PROJECT_LOG.md`, and `docs/HANDOFF.md` before committing.

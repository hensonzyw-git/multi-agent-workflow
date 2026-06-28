# Handoff — Multi-Agent Workflow

Start here after `AGENTS.md`.

## Read First

1. `CLAUDE.md`
2. `PROJECT_STATE.md`
3. `docs/DECISIONS.md`
4. `README.md`

## Continue From

The repo is being adapted so Claude Code and Codex can share one workflow. Keep `spec.md` and `decision-log.md` as the shared protocol.

## Guardrails

- Do not make agents rely on conversation memory.
- Do not skip human gates.
- Keep target repo changes separate from workflow repo changes.
- When changing workflow behavior, update templates and docs together.

## Next Useful Improvement

Add a project-context template that target repos can copy:

- `AGENTS.md`
- `PROJECT_STATE.md`
- `docs/DECISIONS.md`
- `docs/PROJECT_LOG.md`
- `docs/HANDOFF.md`

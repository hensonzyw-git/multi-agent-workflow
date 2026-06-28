# Decisions — Multi-Agent Workflow

## D1 — Spec Is The Single Source Of Truth

Every goal must have a `projects/<slug>/spec.md`. Agents start cold, so all downstream work must depend on files, not conversation memory.

## D2 — Human Gates Are Mandatory

The workflow stops after PRD, design, and build/review/test stages for human approval or rework. Do not auto-advance past gates.

## D3 — Workflow Repo And Target Repo Are Separate

The workflow repo stores agent prompts, templates, and goal specs. The target repo stores production code and project-specific context files.

## D4 — Claude Code And Codex Share The Same Protocol

Claude Code can use global subagents. Codex can use the same role prompts with Codex sub-agents. Both should read and update the same `spec.md` / `decision-log.md`.

## D5 — Design Stage Must Produce Reviewable Visual Evidence

The designer should produce `design.md`, `mockup.html`, and `visual-review.md` unless a stronger design artifact is explicitly available and sufficient.

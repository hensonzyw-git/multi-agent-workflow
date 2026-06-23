# Spec — <goal title>

> Single source of truth for this goal. Every subagent reads this first and writes its
> outputs back here / into this folder. Keep it current.

- **Slug:** `<kebab-slug>`
- **Created:** <YYYY-MM-DD>
- **Target repo / path:** <absolute path of the codebase this goal modifies>
- **Status:** intake | prd | design | build | done

## Goal
<One or two sentences. What outcome do we want?>

## Scope
<What's in. The minimum that satisfies the goal.>

## Out of scope
<What we are explicitly NOT doing in this iteration.>

## Constraints
<Tech stack, deadlines, must-reuse components, platform, anything non-negotiable.>

## Assumptions
<Everything assumed but not confirmed. Surface, don't bury.>

## Open questions
<Anything that could change direction. Resolve the load-bearing ones at GATE 1.>

---

## Stage outputs (filled as the pipeline runs)

### PRD  →  `prd.md`
<link + 3-bullet summary once written>

### Design  →  `design.md`
<link + mockup link once written>

### Build
- **Files changed:** <list>
- **How to run / verify:** <commands>
- **Key decisions:** <notes>

### Review  →  `review.md`
<blocker / should-fix counts; go-no-go>

### Tests  →  `test-results.md`
<cases run; passed/failed; manual checks for GATE 3>

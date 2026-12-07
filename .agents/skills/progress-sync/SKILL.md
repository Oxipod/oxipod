---
name: progress-sync
description: >-
  Synchronizes persistent memory (memory/PROJECT_STATE.md, memory/DECISIONS.md)
  and work plans (plans/ROADMAP.md, plans/phase-*.md) in English after completing
  milestones or making technical decisions.
---

# Skill: `progress-sync`

Use this procedure after finishing any milestone, significant task, or architectural decision. All updates MUST be written in English.

## Steps

1. **Update Active Phase Plan (`plans/phase-*.md`)**:
   - Check off completed tasks (`[x]`).
   - Add concise notes if any task uncovered new dependencies or blockers.

2. **Update Master Dashboard (`plans/ROADMAP.md`)**:
   - Recalculate the progress percentage and status (`Pending`, `In Progress`, `Completed`, `Blocked`) of the affected phase.
   - Update the `Last updated` date.

3. **Update Project State (`memory/PROJECT_STATE.md`)**:
   - Update the repository status table, active phase, and immediate next step.

4. **Log Decisions (`memory/DECISIONS.md`)**:
   - Add a dated entry in English for any new technical decision.
   - For major structural decisions, create a new ADR in `docs/adr/NNNN-title.md`.

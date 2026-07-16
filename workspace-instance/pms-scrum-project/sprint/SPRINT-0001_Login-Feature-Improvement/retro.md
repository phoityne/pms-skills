# SPRINT-0001 Retrospective

## Status
Complete

## Overview
Sprint Retrospective inspects how the Sprint went with regard to people,
relationships, process, and tools, and plans improvements.

## What Went Well

- Combining PBI-0001 and PBI-0002 into a single SBI (SBI-0001) worked well
  because both PBIs touch the same login screen and user journey — this
  avoided duplicated design/coding effort.
- The new `backlog/`・`sprint/` flat top-level structure (post Phase A fix)
  made cross-referencing (PBI-STATUS ↔ SPRINT-STATUS ↔ SBI-STATUS) simple
  and unambiguous during this run.

## Problems and Root Causes

- Actual build/test command execution was skipped for this SBI (per explicit
  user direction for this validation run), so `03_dev_loop.md` records a
  design-to-code correspondence check rather than a real build/test log.
  Root cause: `AGENTS.md`'s `BUILD_COMMAND`/`TEST_COMMAND`/`WORKSPACE_PATH`
  placeholders were never filled in for this sandbox project.

## Improvement Actions

| Action | Owner | Target Sprint |
|--------|-------|----------------|
| Fill in `BUILD_COMMAND`/`TEST_COMMAND`/`WORKSPACE_PATH` in `AGENTS.md` before the next Sprint that needs real build/test execution | Project owner | SPRINT-0002 |

## Completion Conditions
- [x] At least one improvement action recorded

## Notes
Sprint Retrospective completed 2026-07-01.

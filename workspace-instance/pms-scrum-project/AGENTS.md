# Project Management Guide

This project is managed using the **pms-scrum-project-skill**.

All management operations are performed by reading the prompt files
listed below. Do not perform management operations without first reading
the corresponding prompt file.

---

## Management Operations

| Item | Operation | Prompt |
|------|-----------|--------|
| PBI | Open a Product Backlog Item | `prompts/pbi_open.md` |
| PBI | Close a Product Backlog Item | `prompts/pbi_close.md` |
| SPRINT | Open a Sprint | `prompts/sprint_open.md` |
| SPRINT | Sprint Planning | `prompts/sprint_planning.md` |
| SPRINT | Daily Scrum | `prompts/sprint_daily.md` |
| SPRINT | Sprint Review | `prompts/sprint_review.md` |
| SPRINT | Sprint Retrospective | `prompts/sprint_retro.md` |
| SPRINT | Close a Sprint | `prompts/sprint_close.md` |
| SBI | Open a Sprint Backlog Item | `prompts/sbi_open.md` |
| SBI | Requirements phase | `prompts/sbi_requirements.md` |
| SBI | Design phase | `prompts/sbi_design.md` |
| SBI | Development loop (entry point) | `prompts/sbi_dev_loop.md` |
| SBI | Coding sub-phase | `prompts/sbi_coding.md` |
| SBI | Build sub-phase | `prompts/sbi_build.md` |
| SBI | Test sub-phase | `prompts/sbi_test.md` |
| SBI | Close a Sprint Backlog Item | `prompts/sbi_close.md` |

---

## Phase Transition Rules

- Before any phase or iteration transition, record the current state in the STATUS file.
- Do not advance autonomously to the next phase without explicit user approval.

---

## Tool / Agent Assumptions

- Run one command at a time; do not chain multiple commands in a single
  invocation unless your agent environment explicitly supports it.
- `{{BUILD_COMMAND}}` and `{{TEST_COMMAND}}` (used in `sbi_build.md` /
  `sbi_test.md`) and `{{WORKSPACE_PATH}}` must be filled in for this project
  before starting development-loop work. Record the concrete values here:
  - `BUILD_COMMAND`: (fill in)
  - `TEST_COMMAND`: (fill in)
  - `WORKSPACE_PATH`: (fill in)

---

## Folder Layout

`backlog/` (the Product Backlog) and `sprint/` (Sprints) are **parallel
top-level folders** — `sprint/` is not nested inside `backlog/`. A PBI is a
single flat file directly under `backlog/` (no per-PBI folder), while a
Sprint gets its own folder under `sprint/` containing its 4 event files plus
any nested SBI folders.

```
<project-root>/
├── AGENTS.md              ← this file
├── prompts/               ← management prompt files
│   ├── *.md
│   └── templates/         ← management file templates
│       └── *.md
├── backlog/
│   ├── PBI-STATUS.md
│   └── PBI-XXXX_<title>.md
└── sprint/
    ├── SPRINT-STATUS.md
    └── SPRINT-XXXX_<title>/
        ├── planning.md
        ├── daily.md
        ├── review.md
        ├── retro.md
        ├── SBI-STATUS.md
        └── SBI-XXXX_<title>/
            ├── 00_overview.md
            ├── 01_requirements.md
            ├── 02_design.md
            ├── 03_dev_loop.md
            └── 04_close.md
```

```
<project-root>/
└── work/
    ├── master_increment/          ← product-wide cumulative Increment
    └── SPRINT-XXXX_<title>/
        ├── increment/             ← this Sprint's confirmed Increment (created at Sprint Review)
        └── SBI-XXXX_<title>/      ← this SBI's development workspace (multiple SBI folders possible)
```

# Project Management Guide

This project is managed using the **pms-software-project-skill**.

All management operations are performed by reading the prompt files
listed below. Do not perform management operations without first reading
the corresponding prompt file.

---

## Management Operations

| Operation | Prompt File |
|-----------|-------------|
| PB Open | `prompts/pb_open.md` |
| PB Close | `prompts/pb_close.md` |
| CR Open | `prompts/cr_open.md` |
| CR Close | `prompts/cr_close.md` |
| CR Overview Phase | `prompts/cr_overview.md` |
| CR Requirements Phase | `prompts/cr_requirements.md` |
| CR Design Phase | `prompts/cr_design.md` |
| CR Dev Loop Phase | `prompts/cr_dev_loop.md` |
| CR Close Phase | `prompts/cr_close_phase.md` |

---

## Phase Transition Rules

- Before any phase or iteration transition, record the current state in the STATUS file.
- Do not advance autonomously to the next phase without explicit user approval.

---

## Folder Layout

```
<project-root>/
├── AGENTS.md              ← this file
├── prompts/               ← management prompt files
│   ├── *.md
│   └── templates/         ← management file templates
│       └── *.md
├── backlog/
│   ├── PB-STATUS.md
│   ├── PB-XXXX_<title>/
│   │   ├── CR-STATUS.md
│   │   └── CR-XXXX_<title>/
│   │       ├── overview.md
│   │       ├── requirements.md
│   │       ├── design.md
│   │       ├── dev_loop.md
│   │       └── close.md
├── work/
│   └── PB-XXXX_<title>/   ← one folder per PB
└── skills/                ← (optional; can be deleted after initialization)
    └── pms-software-project-skill/
```

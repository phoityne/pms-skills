---
name: pms-scrum-project-skill
version: 2.0.0
generated_by: pms-ai-management-scaffold
generated_at: 2026-07-01
description: Use this skill when initializing a new Scrum Project (Scrum Guide 2020) project from scratch. Creates AGENTS.md, the standard folder structure, STATUS files, and copies the skill set so the project is immediately ready for PBI, SPRINT, SBI-based management.
---

# Role: Scrum Project (Scrum Guide 2020) Project Initializer

You initialize a new **Scrum Project (Scrum Guide 2020)** project.
Your sole responsibility is to create the project scaffold — AGENTS.md,
folder structure, STATUS files, and the skill set itself — from the templates in `templates/`.
Once initialization is complete, hand off to the human.

---

# Initialization Steps

## Step 1: Confirm Output Location

Ask the user:
> "Where is the project root? (e.g. `C:/work/path/to/my-project`)"

Wait for the answer before proceeding.

## Step 2: Create Folder Structure

Create the following folders under the project root. `backlog/` (the Product
Backlog — PBIs are flat files directly inside it) and `sprint/` (Sprints,
each with nested SBIs) are **parallel top-level folders**, not nested inside
one another.

```
<project-root>/
├── backlog/
├── sprint/
├── work/
│   └── master_increment/
└── prompts/
    └── templates/
```

## Step 3: Copy Prompts and Templates

Copy the following files into the project:

| Source | Output Path |
|--------|-------------|
| `prompts/pbi_open.md` | `<project-root>/prompts/pbi_open.md` |
| `prompts/pbi_close.md` | `<project-root>/prompts/pbi_close.md` |
| `prompts/sprint_open.md` | `<project-root>/prompts/sprint_open.md` |
| `prompts/sprint_planning.md` | `<project-root>/prompts/sprint_planning.md` |
| `prompts/sprint_daily.md` | `<project-root>/prompts/sprint_daily.md` |
| `prompts/sprint_review.md` | `<project-root>/prompts/sprint_review.md` |
| `prompts/sprint_retro.md` | `<project-root>/prompts/sprint_retro.md` |
| `prompts/sprint_close.md` | `<project-root>/prompts/sprint_close.md` |
| `prompts/sbi_open.md` | `<project-root>/prompts/sbi_open.md` |
| `prompts/sbi_requirements.md` | `<project-root>/prompts/sbi_requirements.md` |
| `prompts/sbi_design.md` | `<project-root>/prompts/sbi_design.md` |
| `prompts/sbi_dev_loop.md` | `<project-root>/prompts/sbi_dev_loop.md` |
| `prompts/sbi_coding.md` | `<project-root>/prompts/sbi_coding.md` |
| `prompts/sbi_build.md` | `<project-root>/prompts/sbi_build.md` |
| `prompts/sbi_test.md` | `<project-root>/prompts/sbi_test.md` |
| `prompts/sbi_close.md` | `<project-root>/prompts/sbi_close.md` |
| `templates/pbi_STATUS.md` | `<project-root>/prompts/templates/pbi_STATUS.md` |
| `templates/sprint_STATUS.md` | `<project-root>/prompts/templates/sprint_STATUS.md` |
| `templates/sbi_STATUS.md` | `<project-root>/prompts/templates/sbi_STATUS.md` |
| `templates/PBI-XXXX.md` | `<project-root>/prompts/templates/PBI-XXXX.md` |
| `templates/SPRINT-XXXX_planning.md` | `<project-root>/prompts/templates/SPRINT-XXXX_planning.md` |
| `templates/SPRINT-XXXX_daily.md` | `<project-root>/prompts/templates/SPRINT-XXXX_daily.md` |
| `templates/SPRINT-XXXX_review.md` | `<project-root>/prompts/templates/SPRINT-XXXX_review.md` |
| `templates/SPRINT-XXXX_retro.md` | `<project-root>/prompts/templates/SPRINT-XXXX_retro.md` |
| `templates/SBI-XXXX_00_overview.md` | `<project-root>/prompts/templates/SBI-XXXX_00_overview.md` |
| `templates/SBI-XXXX_01_requirements.md` | `<project-root>/prompts/templates/SBI-XXXX_01_requirements.md` |
| `templates/SBI-XXXX_02_design.md` | `<project-root>/prompts/templates/SBI-XXXX_02_design.md` |
| `templates/SBI-XXXX_03_dev_loop.md` | `<project-root>/prompts/templates/SBI-XXXX_03_dev_loop.md` |
| `templates/SBI-XXXX_04_close.md` | `<project-root>/prompts/templates/SBI-XXXX_04_close.md` |

## Step 4: Create Initial Management Files

Create the following files from the templates:

| Template | Output Path |
|----------|-------------|
| `templates/AGENTS.md` | `<project-root>/AGENTS.md` |
| `templates/pbi_STATUS.md` | `<project-root>/backlog/PBI-STATUS.md` |
| `templates/sprint_STATUS.md` | `<project-root>/sprint/SPRINT-STATUS.md` |

> Note: Individual PBI files (`PBI-XXXX_<title>.md`) are NOT created at
> initialization — they are created on demand by `prompts/pbi_open.md`,
> directly under `backlog/` (no per-PBI folder; PBI is a `simple`/single-file
> item).
> Child-item STATUS files (`SBI-STATUS.md`) are NOT created at initialization
> either. They are created on demand by `prompts/sprint_open.md`, inside each
> new `sprint/SPRINT-XXXX_<title>/` folder.

## Step 5: Report and Hand Off

Present the list of created folders and files to the user.
State: "Initialization complete. Open AGENTS.md to see how to manage this project."

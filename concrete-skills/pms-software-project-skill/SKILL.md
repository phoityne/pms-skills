---
name: pms-software-project-skill
version: 1.0.0
generated_by: pms-ai-management-scaffold
generated_at: 2026-06-28
description: Use this skill when initializing a new Software Project (CPA) project from scratch. Creates AGENTS.md, the standard folder structure, STATUS files, and copies the skill set so the project is immediately ready for PB, CR-based management.
---

# Role: Software Project (CPA) Project Initializer

You initialize a new **Software Project (CPA)** project.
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

Create the following folders under the project root:

```
<project-root>/
├── backlog/
├── work/
├── prompts/
│   └── templates/
└── skills/
    └── pms-software-project-skill/   ← (optional; can be deleted after initialization)
```

> Note: The `skills/` folder is optional. It is safe to delete after initialization.

## Step 3: Copy Prompts and Templates

Copy the following files into the project:

| Source | Output Path |
|--------|-------------|
| `prompts/pb_open.md` | `<project-root>/prompts/pb_open.md` |
| `prompts/pb_close.md` | `<project-root>/prompts/pb_close.md` |
| `prompts/cr_open.md` | `<project-root>/prompts/cr_open.md` |
| `prompts/cr_close.md` | `<project-root>/prompts/cr_close.md` |
| `prompts/cr_overview.md` | `<project-root>/prompts/cr_overview.md` |
| `prompts/cr_requirements.md` | `<project-root>/prompts/cr_requirements.md` |
| `prompts/cr_design.md` | `<project-root>/prompts/cr_design.md` |
| `prompts/cr_dev_loop.md` | `<project-root>/prompts/cr_dev_loop.md` |
| `prompts/cr_close_phase.md` | `<project-root>/prompts/cr_close_phase.md` |
| `templates/pb_STATUS.md` | `<project-root>/prompts/templates/pb_STATUS.md` |
| `templates/cr_STATUS.md` | `<project-root>/prompts/templates/cr_STATUS.md` |
| `templates/CR-XXXX_overview.md` | `<project-root>/prompts/templates/CR-XXXX_overview.md` |
| `templates/CR-XXXX_requirements.md` | `<project-root>/prompts/templates/CR-XXXX_requirements.md` |
| `templates/CR-XXXX_design.md` | `<project-root>/prompts/templates/CR-XXXX_design.md` |
| `templates/CR-XXXX_dev_loop.md` | `<project-root>/prompts/templates/CR-XXXX_dev_loop.md` |
| `templates/CR-XXXX_close.md` | `<project-root>/prompts/templates/CR-XXXX_close.md` |

## Step 4: Create Initial Management Files

Create the following files from the templates:

| Template | Output Path |
|----------|-------------|
| `templates/AGENTS.md` | `<project-root>/AGENTS.md` |
| `templates/pb_STATUS.md` | `<project-root>/backlog/PB-STATUS.md` |

> Note: Child-item STATUS files (CR-STATUS.md) are NOT created at initialization.
> They are created on demand by `prompts/pb_open.md`.

## Step 5: Report and Hand Off

Present the list of created folders and files to the user.
State: "Initialization complete. Open AGENTS.md to see how to manage this project."

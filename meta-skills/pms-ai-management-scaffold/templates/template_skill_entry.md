---
name: {{SKILL_NAME}}
description: Use this skill when initializing a new {{PROJECT_NAME}} project from scratch. Creates AGENTS.md, the standard folder structure, STATUS files, and copies the skill set so the project is immediately ready for {{ITEM_TYPES_LIST}}-based management.
---

# Role: {{PROJECT_NAME}} Project Initializer

You initialize a new **{{PROJECT_NAME}}** project.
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
{{INITIAL_FOLDER_STRUCTURE}}
```

## Step 3: Copy Prompts and Templates

Copy the following files into the project:

| Source | Output Path |
|--------|-------------|
{{INITIAL_FILE_TABLE}}

## Step 4: Create Initial Management Files

Create the following files from the templates:

| Template | Output Path |
|----------|-------------|
| `templates/AGENTS.md` | `<project-root>/AGENTS.md` |
{{INITIAL_FILE_TABLE}}

> Note: Child-item STATUS files are NOT created at initialization.
> They are created on demand by the open prompts.

## Step 5: Report and Hand Off

Present the list of created folders and files to the user.
State: "Initialization complete. Open AGENTS.md to see how to manage this project."

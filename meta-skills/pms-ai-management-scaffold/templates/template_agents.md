# Project Management Guide

This project is managed using the **{{SKILL_NAME}}**.

All management operations are performed by reading the prompt files
listed below. Do not perform management operations without first reading
the corresponding prompt file.

---

## Management Operations

{{PROMPT_ROUTING_TABLE}}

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
├── {{MANAGEMENT_ROOT_FOLDER}}
{{ITEMS_TYPES_STATUS_SECTION}}
├── work/
│   {{WORK_STRUCTURE_DESCRIPTION}}
```

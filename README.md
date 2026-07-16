# pms-skills

A unified ecosystem for managing and testing AI Agent Skills and their execution workspaces. This repository serves as the definitive hub for AI-driven management and development toolsets under the `pms-` standard, enforcing a strict boundary between human-driven **Direction & Policy** and AI-led **Execution & Process**.

## Architecture & Repository Structure

To comply with AI client auto-discovery and constraints regarding context boundaries, this repository maintains a flat structure within role-specific top-level directories (`meta-skills/`, `concrete-skills/`, and `workspace-instance/`).

```text
pms-skills/
├── README.md                      # Ecosystem catalog and test tracking
│
├── meta-skills/                   # [Meta Layer] Factories and structural blueprints
│   ├── pms-ai-ide-factory/        # Generates specialized engineering skills
│   │     └── SKILL.md
│   └── pms-ai-management-scaffold/# Generates process & project management skills
│         └── SKILL.md
│
├── concrete-skills/              # [Execution Layer] Production-ready agent skills
│   ├── pms-software-project-skill/    # T-01: Tailored software PM instructions
│   │     └── SKILL.md
│   └── pms-scrum-project-skill/               # T-03: Agile Scrum execution protocols
│         └── SKILL.md             # (Additional skills: T-04 to T-06)
│
└── workspace-instance/           # [Sandbox Layer] Verification & output evidence
     ├── t01-software-project/     # Static output evidence for T-01
     └── t03-scrum/                # Static output evidence for T-03
```

---

## Design Principles

### 1. The Factory Pattern (Meta to Instance)

Instead of writing point-solution agent skills manually, structural blueprints are maintained inside `meta-skills/`. These "factories" output decoupled, specialized skills into `concrete-skills/`.

### 2. Context Isolation

Every directory under `concrete-skills/` must be treated as an isolated, self-contained module. All relative paths defined inside a skill's `SKILL.md` must resolve within its own subdirectory boundary. They must never break out into parent or sibling directories.

### 3. Traceability

To maintain strict configuration control over AI-generated outputs, every generated skill must contain tracking metadata within its `SKILL.md` front matter:

```markdown
---
name: pms-haskell-dev-skill
version: 1.0.0
generated_by: pms-ai-ide-factory
generated_at: 2026-06-28
---

```

---

## Verification Matrix & Test Tracking

The `workspace-instance/` directory acts as a dedicated sandbox to evaluate agent competency, verify patch/diff execution, and archive concrete execution evidence.

| Test ID | Target / Artifact | Workspace Path | Verification Status | Notes |
| --- | --- | --- | --- | --- |
| **T-01** | Software Project Management Skill | `workspace-instance/t01-software-project/` | Passed | Regenerated successfully; `SKILL.md` refined. |
| **T-03** | Scrum Skill | `workspace-instance/t03-scrum/` | TODO | Pending verification. |

---

## Workspace Integration Guide (e.g., Zed Editor)

Because AI clients natively require skill directories to be direct children of the auto-discovery root, do not symlink or register the top-level `pms-skills` repository blindly.

### Local Registration

When configuring your project-local or global agent skills folder (`.agents/skills/`), symlink the **inner individual skill folders** directly to ensure proper client indexing:

```bash
# Correct indexing layout:
ln -s /path/to/pms-skills/concrete-skills/pms-software-project-skill ~/.agents/skills/pms-software-project-skill

```

---

## Credits & Role Policy

* **Direction & Policy Lead:** `phoityne`
* **Execution & Process Lead:** `gemini`

```

```
# pms-ai-management-scaffold

A **meta skill** that scaffolds AI-driven management processes for any domain.

Where `pms-ai-ide-factory` generates a skill for *building software*,
`pms-ai-management-scaffold` generates the skill set and folder structure for
*managing anything* — software projects, ITSM operations, service requests,
incidents, or any domain that has management items with lifecycles.

---

## The Three-Level Hierarchy

```
Meta Skill (this repository)
    pms-ai-management-scaffold
    "A skill that produces management structures"
         │
         │  generates
         ▼
Skill (domain-specific management skill set)
    e.g. pms-software-project-skill/   ← Software project backlog management
    e.g. pms-scrum-project-skill/          ← Incident/Problem/Change management
    e.g. service-desk-skill/           ← Service Request / Task / Approval management
    "A skill that tells AI how to manage items in this domain"
         │
         │  AI uses to manage
         ▼
Instance (actual project or operation)
    e.g. c:/work/haskell/pms-local/   ← software project
    e.g. ops-team-workspace/          ← ITSM operation
    "The real place where management happens"
```

This mirrors the metaclass / class / instance relationship:

| OOP concept | Skill equivalent | Role |
|-------------|-----------------|------|
| metaclass | `pms-ai-management-scaffold` | Defines how management skill sets are created |
| class | a generated skill (e.g. `pms-software-project-skill`) | Defines how a specific domain is managed |
| instance | your project or ops workspace | Where management actually happens |

Compare with the sibling meta skill:

| Meta Skill | Domain | Generates |
|-----------|--------|-----------|
| `pms-ai-ide-factory` | Software development | Dev skill (REPL, build, test workflows) |
| `pms-ai-management-scaffold` | Any managed domain | Management skill set (open, close, status, flow) |

---

## Core Insight: What Management Really Is

Any management domain — software development, ITSM, manufacturing, legal —
shares the same skeleton:

```
1. Management Items    : What are we managing?
                         (Epic, Story, Task / Incident, Problem, Change, SR / ...)

2. Item Lifecycle      : What states does each item pass through?
                         (Open → In Progress → Closed, or more complex)

3. Item Flow           : How do items connect to each other?
                         (Incident → triggers → Problem → triggers → Change)

4. Per-item Skills     : What does the AI do at each lifecycle gate?
                         (skill_open, skill_close, skill_iteration for items with sub-phases)

5. Status Visibility   : How is the state of all items visible at a glance?
                         (STATUS.md per item type, summary STATUS.md at root)

6. Folder Structure    : Where do items and their artifacts live?
                         (flat / parent-child / deep hierarchy — domain-specific)
```

This skeleton is what `pms-ai-management-scaffold` captures through a structured
interview and then generates as a concrete skill set.

---

## What This Skill Does

`pms-ai-management-scaffold` guides an AI agent through three phases:

### Phase 1 — Interview

The agent interviews the user in five steps:

| Step | What's collected |
|------|------------------|
| **1. Management item types** | All item types, their lifecycle states, ID format, and management file split pattern (simple single-file vs. split multi-file per item). |
| **2. Item references** | Whether items reference one another (e.g. INC-STATUS records related PRB-ID). Entry points can be multiple. |
| **3. Management folder** | The name and internal structure of the root management folder (e.g. `backlog/`). |
| **4. work/ folder structure** | How the `work/` folder is organized (mirrors the management structure / one folder per codebase / flat / custom). |
| **5. Output path** | Where the generated skill set should be saved. |

One step at a time, with confirmation before moving to the next.

### Phase 2 — Generation

Using the collected information, the agent generates:

```
<output>/
├── SKILL.md                     ← Entry point for the generated management skill
├── AGENTS.md                    ← Project context file for AI agents
│
├── prompts/                     ← Generated skill set
│   ├── <item>_open.md           ← How to open an item (per item type)
│   ├── <item>_close.md          ← How to close an item (per item type)
│   └── <item>_<phase>.md        ← Phase skill for split-file items (per split file)
│
└── templates/                   ← Stub files for each item type
    ├── STATUS.md
    ├── <item>_STATUS.md         ← Per-item-type STATUS stub
    ├── <ITEM>-XXXX.md           ← Simple item stub
    └── <ITEM>-XXXX_<phase>.md   ← Split item stubs (one per split file)
```

### Phase 3 — Verification

The agent checks every generated file against three checks before reporting
completion: no leftover `{{...}}` placeholders, all mandatory files exist, and
the generated structure matches what was agreed on in the interview.

---

## What Gets Generated: Concrete Examples

### Example A — Software Project Backlog

Interview answers:
- Items: Epic (simple), Story (simple), Task (simple), Bug (simple)
- References: Epic-STATUS records related Story IDs; Story-STATUS records related Task IDs
- Management folder: `backlog/` — one STATUS file per item type at root
- Work: one folder per codebase, e.g. `work/app/`, `work/lib/`

Generated skill set:
```
SKILL.md
AGENTS.md
prompts/epic_open.md
prompts/epic_close.md
prompts/story_open.md
prompts/story_close.md
prompts/task_open.md
prompts/task_close.md
prompts/bug_open.md
prompts/bug_close.md
templates/STATUS.md
templates/epic_STATUS.md
templates/story_STATUS.md
templates/task_STATUS.md
templates/bug_STATUS.md
templates/EPIC-XXXX.md
templates/STORY-XXXX.md
templates/TASK-XXXX.md
templates/BUG-XXXX.md
```

### Example B — ITSM Operation

Interview answers:
- Items: Incident (simple), Problem (simple), Change (split: overview / assessment / implementation / close)
- References: INC-STATUS records related PRB-ID; PRB-STATUS records related CHG-ID
- Management folder: `tickets/` — one subfolder per item type
- Work: minimal

Generated skill set:
```
SKILL.md
AGENTS.md
prompts/incident_open.md
prompts/incident_close.md
prompts/problem_open.md
prompts/problem_close.md
prompts/change_open.md
prompts/change_close.md
prompts/change_assessment.md       ← Change split phase skill
prompts/change_implementation.md   ← Change split phase skill
templates/STATUS.md
templates/incident_STATUS.md
templates/INC-XXXX.md
templates/problem_STATUS.md
templates/PRB-XXXX.md
templates/change_STATUS.md
templates/CHG-XXXX_overview.md
templates/CHG-XXXX_assessment.md
templates/CHG-XXXX_implementation.md
templates/CHG-XXXX_close.md
```

---

## File Structure

```
pms-ai-management-scaffold/
│
├── SKILL.md                       ← Meta skill entry point
│
├── skills/                        ← How this meta skill runs its own three phases
│   ├── skill_interview.md         ← Phase 1: structured user interview
│   ├── skill_generate.md          ← Phase 2: file generation
│   └── skill_verify.md            ← Phase 3: completion verification
│
└── templates/                     ← Abstract stubs filled in during Phase 2
    ├── template_agents.md         ← AGENTS.md stub
    ├── template_status.md         ← Root STATUS.md stub
    ├── template_item_status.md    ← Per-item-type STATUS stub
    ├── template_item_file.md      ← Simple item file stub
    ├── template_item_phase_file.md← Split item phase file stub
    ├── template_skill_entry.md    ← SKILL.md stub
    ├── template_skill_open.md     ← skill_open stub
    ├── template_skill_close.md    ← skill_close stub
    └── template_skill_phase.md    ← Phase skill stub (for split-file items)
```

### The `templates/` directory

`templates/` holds the abstract stubs that Phase 2 fills in. Each template
uses `{{...}}` placeholders (e.g. `{{ITEM_TYPE}}`, `{{ITEM_ID_FORMAT}}`,
`{{LIFECYCLE_STATES}}`) that are replaced with domain-specific values
collected during the interview.

| Template | Generated as |
|----------|--------------|
| `template_agents.md` | `<output>/AGENTS.md` |
| `template_skill_entry.md` | `<output>/SKILL.md` |
| `template_skill_open.md` | `<output>/prompts/<item>_open.md` (per item type) |
| `template_skill_close.md` | `<output>/prompts/<item>_close.md` (per item type) |
| `template_skill_phase.md` | `<output>/prompts/<item>_<phase>.md` (per split-file phase) |
| `template_status.md` | `<output>/templates/STATUS.md` |
| `template_item_status.md` | `<output>/templates/<item>_STATUS.md` (per item type) |
| `template_item_file.md` | `<output>/templates/<ITEM>-XXXX.md` (simple items) |
| `template_item_phase_file.md` | `<output>/templates/<ITEM>-XXXX_<phase>.md` (split items, per phase) |

---

## Design Philosophy

### Why not hand-craft a new skill set for every domain?

A domain-specific skill set (a software project skill, an ITSM skill, ...)
encodes concrete knowledge: item types, lifecycle states, naming conventions.
`pms-ai-management-scaffold` sits one level above that — it doesn't know any
single domain itself, but knows how to *interview* a user and *generate* a
skill set for whichever domain they describe. Without this meta skill, every
new domain would be hand-crafted from scratch with no shared structure.

### Why `scaffold` and not `factory`?

A factory produces a finished, runnable product.
A scaffold produces the *structure* that makes managed work possible.
The output of this skill is not something you run — it is something you *work
inside*. That distinction matters: the generated files are the environment for
the AI agent, not the agent itself.

### Why is item flow a first-class concern?

In ITSM, the relationship between Incident → Problem → Change is not optional
structure — it is the core of the process. In a software project backlog,
Epic → Story → Task plays the same role. The flow between items determines
which STATUS files need cross-references, which skill files need to mention
triggering downstream items, and how the top-level STATUS.md aggregates
visibility.

Treating flow as a first-class concern at interview time prevents the generated
skill set from being a collection of isolated open/close scripts with no
connective tissue.

### The minimal guarantee

Every generated management skill set guarantees, at minimum:

- **AGENTS.md** — project context for AI agents entering the workspace
- **STATUS.md** per item type — always know where things stand
- **skill_open** per leaf item type — consistent item creation
- **skill_close** per leaf item type — consistent item completion

Everything else (phase skills for split-file items, the exact `work/` layout,
the management folder name) is domain-specific and determined by the interview.

---

## Relationship to Sibling Skills

```
pms-ai-ide-factory
    → Reference output: pms-hs-cabal-project-skill  (Haskell / cabal / GHCi)

pms-ai-management-scaffold
    → Reference output: pms-software-project-skill  (software project backlog)
    → Reference output: pms-scrum-project-skill         (ITSM Incident/Problem/Change)
```

This project (`c:/work/haskell/pms-local/`) is itself a living proof of
concept: its `prompts/` folder, `backlog/` structure, and `AGENTS.md` are
exactly the kind of output that `pms-ai-management-scaffold` generates.

---

## Links

- [pty-mcp-server (Hackage)](https://hackage.haskell.org/package/pty-mcp-server)
- [pty-mcp-server (GitHub)](https://github.com/phoityne/pty-mcp-server)
- [pms-ai-ide-factory](../pms-ai-ide-factory/) — sibling meta skill for dev skills
- [pms-software-project-skill](../../concrete-skills/pms-software-project-skill/) — reference output (software project)
- [pms-scrum-project-skill](../../concrete-skills/pms-scrum-project-skill/) — reference output (ITSM)

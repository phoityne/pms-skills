# skill_generate — Phase 2: Generate Concrete Skill Set

## Role

Using the management structure established in Phase 1 (skill_interview.md),
generate the complete set of concrete skill files.

The generated output falls into two categories:
1. **Management skill files** (under `<output>/prompts/`) — open/close skills and phase skills per management item
2. **Template files** (under `<output>/templates/`) — AGENTS.md, STATUS stubs, and item management file stubs

---

## Generation Algorithm

### Step 1: Generate Entry Point

```
templates/template_skill_entry.md → <output>/SKILL.md
templates/template_agents.md     → <output>/templates/AGENTS.md
```

### Step 2: Generate prompts/ (per management item)

For each management item in MANAGEMENT_ITEMS:

```
[For each item]

Always generate:
  → <output>/prompts/<item_lower>_open.md
    from templates/template_skill_open.md

  → <output>/prompts/<item_lower>_close.md
    from templates/template_skill_close.md

If file_split = split:
  → For each file in split_files:
      <output>/prompts/<item_lower>_<split_file_stem>.md
      from templates/template_skill_phase.md
    (These are the management file phase skills for this item)
```

### Step 3: Generate templates/

Generate STATUS stubs and item management file stubs.

```
For each management item:
  templates/template_item_status.md → <output>/templates/<item_lower>_STATUS.md

For items with file_split = simple:
  templates/template_item_file.md → <output>/templates/<ITEM>-XXXX.md

For items with file_split = split:
  For each file in split_files:
    templates/template_item_phase_file.md → <output>/templates/<ITEM>-XXXX_<split_file_stem>.md
```

> Note: Do NOT generate a generic `STATUS.md`. Each management item has its own
> `<item_lower>_STATUS.md` which serves as its registry. A generic STATUS.md
> would duplicate that information.

---

## Placeholder Substitution Rules

| Placeholder | Value |
|-------------|-------|
| `{{SKILL_NAME}}` | Skill identifier (e.g. `pms-software-project-skill`) — used in YAML `name:` field |
| `{{PROJECT_NAME}}` | Human-readable project/domain name (e.g. `Software Project (CPA)`) — used in YAML `description:` and headings |
| `{{ITEM_TYPE}}` | Management item name (e.g. `PB`, `CR`) |
| `{{ITEM_TYPE_LOWER}}` | Lowercase snake_case (for file names, e.g. `pb`, `cr`) |
| `{{ITEM_ID_FORMAT}}` | ID format (e.g. `PB-XXXX_<title>`) |
| `{{LIFECYCLE_STATES}}` | Lifecycle state sequence (e.g. `Open → In Progress → Closed`) |
| `{{LIFECYCLE_STATES_FIRST}}` | First state of the lifecycle |
| `{{ITEM_REFERENCES}}` | Reference/relationship descriptions from Phase 1 |
| `{{MANAGEMENT_ROOT_FOLDER}}` | Root management folder name (e.g. `backlog/`) |
| `{{ITEM_FOLDER_PATH}}` | Folder path where this item's folders are created (e.g. `backlog/` for PB, `backlog/<PB-XXXX_title>/` for CR) |
| `{{ITEM_STATUS_PATH}}` | Path to the STATUS file that lists items of this type (e.g. `backlog/PB-STATUS.md` for PB, `backlog/<PB-XXXX_title>/CR-STATUS.md` for CR) |
| `{{CHILD_STATUS_FILE}}` | Name of the STATUS file created inside the new item folder when this item is opened (e.g. PB open creates `CR-STATUS.md` inside the PB folder). Empty if this item has no child item type. |
| `{{CHILD_STATUS_TEMPLATE}}` | Template file name corresponding to `{{CHILD_STATUS_FILE}}` (e.g. `cr_STATUS.md`) |
| `{{WORK_FOLDER_PATH}}` | Path under `work/` where the work folder for this item is created (e.g. `PB-XXXX_<title>` for PB-level items). Determined by `WORK_STRUCTURE` from Phase 1. |
| `{{PARENT_STATUS_PATH}}` | Path to the STATUS file of a related (referring) item type, linked from `<item_lower>_STATUS.md` as a cross-reference. Used to populate the `Referred By` column and the References section. (e.g. `backlog/PB-STATUS.md` for CR-STATUS.md, since CRs are referred to by PBs) |
| `{{ITEM_TYPES_LIST}}` | Comma-separated list of all management item types |
| `{{PROMPT_ROUTING_TABLE}}` | Routing table to all generated prompt files. Each path must be `prompts/<file>.md` (relative to project root). Do NOT use `skills/{{SKILL_NAME}}/prompts/` paths — prompts are copied to `prompts/` at initialization and `skills/` may be deleted. |
| `{{SPLIT_FILES_LIST}}` | List of split management files for this item |
| `{{WORK_STRUCTURE_DESCRIPTION}}` | work/ folder structure description |
| `{{ITEMS_TYPES_STATUS_SECTION}}` | Per-item STATUS file entries for the folder layout in AGENTS.md |
| `{{INITIAL_FOLDER_STRUCTURE}}` | Tree of folders to create during project initialization. Always includes the management root folder (e.g. `backlog/`), `work/`, `prompts/`, `prompts/templates/`. Do NOT include a `skills/` folder — prompts are copied to `prompts/` and that is sufficient. |
| `{{INITIAL_FILE_TABLE}}` | Markdown table of source→output path mappings for prompts and templates to copy at initialization. Source paths are relative to the skill root (e.g. `prompts/pb_open.md`). Output paths use `<project-root>/prompts/` as the destination. Do NOT include `skills/` copy rows — that step is removed. |

### How to resolve key placeholders

**`{{ITEM_STATUS_PATH}}`**: The STATUS file that lists items of this type.
- Top-level items: `<MANAGEMENT_ROOT_FOLDER>/<ITEM_TYPE_UPPER>-STATUS.md`
  (e.g. `backlog/PB-STATUS.md`)
- Child items (nested under a parent folder): `<MANAGEMENT_ROOT_FOLDER>/<PARENT-XXXX_title>/<ITEM_TYPE_UPPER>-STATUS.md`
  (e.g. `backlog/<PB-XXXX_title>/CR-STATUS.md`)

**`{{CHILD_STATUS_FILE}}` / `{{CHILD_STATUS_TEMPLATE}}`**: Determined by which item type is opened inside this item's folder.
- If opening a PB creates a folder that will contain CRs → `CHILD_STATUS_FILE = CR-STATUS.md`, `CHILD_STATUS_TEMPLATE = cr_STATUS.md`
- If the item has no child items → omit Step 5 from `template_skill_open.md`

**`{{PARENT_STATUS_PATH}}`**: The STATUS file of a related (referring) item type, used for cross-reference.
- Management items are independent and relate through references, not parent-child hierarchy.
- `Refers To`: the item types this item points to (e.g. PB refers to CRs it triggered).
- `Referred By`: the item types that point to this item (e.g. CR is referred by its originating PB).
- For `cr_STATUS.md` (referred to by PBs) → `{{PARENT_STATUS_PATH}}` = `backlog/PB-STATUS.md`
- For a top-level item with no referring item → omit the References section

**`{{WORK_FOLDER_PATH}}`**: The sub-path under `work/` for this item's work folder.
- Determined by the `WORK_STRUCTURE` collected in Phase 1 Step 4.
- Example (mirror management structure, PB-level): `{{WORK_FOLDER_PATH}}` = `` (empty; item folders sit directly under `work/`)
- Example (mirror management structure, CR-level): `{{WORK_FOLDER_PATH}}` = `<PB-XXXX_title>/`
- If the item has no dedicated work folder (e.g. child items share the parent's work folder) → omit Step 5 from `template_skill_open.md`

**`{{INITIAL_FILE_TABLE}}`**: Only files that must exist **before any item is opened**.
- Include: top-level STATUS files (e.g. `pb_STATUS.md` → `backlog/PB-STATUS.md`)
- Do NOT include: a generic `STATUS.md` (redundant if item-specific STATUS files exist)
- Do NOT include: child-item STATUS files (e.g. `cr_STATUS.md` is created by `pb_open.md`, not at initialization)

**`{{SKILL_NAME}}`**: Use the output folder name as-is (e.g. `pms-software-project-skill`).

**`{{PROJECT_NAME}}`**: Derive from the domain name collected in Phase 1.

---

## Generated Output Structure (Examples)

### Example: CPA Development (PB top-level; CR nested under PB)

```
<output>/
├── SKILL.md
├── prompts/
│   ├── pb_open.md           ← creates backlog/<PB>/  and  backlog/<PB>/CR-STATUS.md
│   ├── pb_close.md          ← updates backlog/PB-STATUS.md
│   ├── cr_open.md           ← creates backlog/<PB>/<CR>/  and phase files
│   ├── cr_close.md          ← updates backlog/<PB>/CR-STATUS.md
│   ├── cr_overview.md       ← CR split phase skill
│   ├── cr_requirements.md   ← CR split phase skill
│   ├── cr_design.md         ← CR split phase skill
│   ├── cr_dev_loop.md       ← CR split phase skill
│   └── cr_close_phase.md    ← CR split phase skill
└── templates/
    ├── AGENTS.md
    ├── pb_STATUS.md         ← placed at backlog/PB-STATUS.md on init
    ├── cr_STATUS.md         ← placed at backlog/<PB-XXXX_title>/CR-STATUS.md on pb_open
    ├── PB-XXXX.md           ← PB simple item stub (unused; PB has no single management file)
    ├── CR-XXXX_overview.md
    ├── CR-XXXX_requirements.md
    ├── CR-XXXX_design.md
    ├── CR-XXXX_dev_loop.md
    └── CR-XXXX_close.md
```

### Example: ITSM (Incident/Problem flat; Change split; all top-level)

```
<output>/
├── SKILL.md
├── prompts/
│   ├── incident_open.md
│   ├── incident_close.md
│   ├── problem_open.md
│   ├── problem_close.md
│   ├── change_open.md
│   ├── change_close.md
│   ├── change_assessment.md
│   └── change_implementation.md
└── templates/
    ├── AGENTS.md
    ├── incident_STATUS.md   ← placed at backlog/INC-STATUS.md on init
    ├── problem_STATUS.md    ← placed at backlog/PRB-STATUS.md on init
    ├── change_STATUS.md     ← placed at backlog/CHG-STATUS.md on init
    ├── INC-XXXX.md
    ├── PRB-XXXX.md
    ├── CHG-XXXX_overview.md
    ├── CHG-XXXX_assessment.md
    ├── CHG-XXXX_implementation.md
    └── CHG-XXXX_close.md
```

---

## After Generation

1. Present the list of generated files and folders to the user.
2. Read `skills/skill_verify.md`.
3. Ask the user to confirm before starting Phase 3 (Verify).

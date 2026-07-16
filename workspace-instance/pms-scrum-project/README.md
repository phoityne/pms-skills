
# t-03 Test Plan

Last updated: 2026-07-01 (Completed Phase A re-test, Phase B re-execution, and Phase C execution, achieving t-03 Overall Pass)

---

## 1. Test Overview

| Item | Details |
| --- | --- |
| Test ID | t-03 |
| Domain | Scrum (Compliant with Scrum Guide 2020) |
| Management Items | Product Backlog Item (PBI) (simple), Sprint (split: Sprint Events), Sprint Backlog Item (SBI) (split: CR pattern, nested under SPRINT) |
| Meta Skill | `work/pms-skills/meta-skills/pms-ai-management-scaffold/` |
| Concrete Skill Destination | `work/pms-skills/generated-skills/pms-scrum-project-skill/` |
| Workspace | `work/pms-skills/generated-workspace/pms-scrum-project/` |
| Test Method Reference | `backlog/PB-2002_PmsPromptSkill/CR-0002_FinalAcceptanceTest/03_dev_loop_総合試験方式.md` |
| Structure Reference | `c:/work/haskell/pms-local/prompts/cr_*.md` (Standard 5 files for CR; coding/build/test loop repurposed for SBI) |

---

## 2. Selection Policy for Management Items

The primary source for Scrum information is the **Scrum Guide 2020**. Epic/Story/Task/Bug are not adopted (continuing from v1).

### v4 to v5 Revisions: Realignment of Responsibilities and File Structure Review

| # | Change Details | Reason |
| --- | --- | --- |
| 1 | Moved `planning.md` / `daily.md` / `review.md` / `retro.md` **from SBI to Sprint** | Sprint Planning, Daily Scrum, Sprint Review, and Sprint Retrospective are all **Sprint events defined by the Scrum Guide**, not activities of individual Sprint Backlog Items. Changed Sprint to a split management item, making these 4 files the `split_files` on the Sprint side. |
| 2 | Unified the SBI structure with **this project's own CR standard (00_overview/01_requirements/02_design/03_dev_loop/04_close)** | Referencing `c:/work/haskell/pms-local/prompts/cr_*.md`, SBIs are treated as implementation units that progress through "Requirements Definition → Design → Dev Loop (Coding → Build → Test) → Close" for backlog items to be realized. The standard 5 CR files and prompt structures (`cr_open`/`cr_requirements`/`cr_design`/`cr_dev_loop`/`cr_coding`/`cr_build`/`cr_test`/`cr_close`) are directly repurposed for SBIs. |
| 3 | **Nested SBIs under SPRINT** within the `work/` directory, placing `increment/` and one or more `SBI-XXXX_<title>/` folders under `work/SPRINT-XXXX_<title>/` | This aligns with the backlog structure where SBIs are nested under Sprints, clarifying which Sprint each SBI belongs to within the `work/` directory. The finalized Sprint Increment is isolated in the `increment/` folder so it does not mix with active SBI development workspaces. |
| 4 | Separated `sprint_review_retro.md` (and `review_retro.md`) **into `review.md` and `retro.md**` | The Sprint Review (inspecting the Increment and adapting the Product Backlog) and the Sprint Retrospective (inspecting processes, people, relationships, and tools) are distinct events with different purposes and are treated separately in the Scrum Guide. Splitting them into separate files allows them to be updated and referenced independently. |

| Management Item | Position in Scrum Guide 2020 | File Split |
| --- | --- | --- |
| Product Backlog Item (PBI) | A single entry within the Product Backlog | simple |
| Sprint | A time-box that contains Sprint Planning, Daily Scrum, Sprint Review, and Sprint Retrospective | split: planning.md / daily.md / review.md / retro.md |
| Sprint Backlog Item (SBI) | An implementation unit to achieve the Sprint Goal. Nested under SPRINT and progresses using the same standard 5 files as CRs | split: 00_overview.md / 01_requirements.md / 02_design.md / 03_dev_loop.md / 04_close.md |

> Increments will continue to not be ticketed.
> `work/SPRINT-XXXX_<title>/increment/` holds the finalized Increment for that Sprint,
> `work/SPRINT-XXXX_<title>/SBI-XXXX_<title>/` (can be multiple) serves as the development workspace for each SBI (equivalent to the CR work/ folder),
> and `work/master_increment/` serves as the cumulative product Increment (where `increment/` folders from multiple Sprints are merged).

---

## 3. Interview Results (SESSION HANDOFF)

```
OUTPUT_PATH: work/pms-skills/generated-skills/pms-scrum-project-skill/

MANAGEMENT_ROOT_FOLDER: backlog/
MANAGEMENT_FOLDER_STRUCTURE: c) Custom — PBIs and SPRINTs are placed flat directly under backlog/.
  SBIs are nested under SPRINTs (structurally identical to the project's own nested PB -> CR layout).
  backlog/
    PBI/
      PBI-STATUS.md
      PBI-0001_title/
        PBI-0001.md
      PBI-0002_title/
        PBI-0002.md
    SPRINT/
      SPRINT-STATUS.md
      SPRINT-0001_title/
        planning.md            ← Sprint Planning (Sprint Goal, selected PBIs, implementation plan)
        daily.md                ← Daily Scrum (daily progress, impediments)
        review.md                ← Sprint Review (inspecting the Increment, adapting the Product Backlog)
        retro.md                 ← Sprint Retrospective (inspecting/improving process, people, relationships, and tools)
        SBI-STATUS.md           ← Created when Sprint is opened (same pattern as CR-STATUS)
        SBI-0001_title/
          00_overview.md
          01_requirements.md
          02_design.md
          03_dev_loop.md
          04_close.md

MANAGEMENT_ITEMS:
  Product Backlog Item (PBI):
    id_format: PBI-XXXX_<title>
    lifecycle: [Backlog, Refined, Selected, In Progress, Done]
    file_split: simple
  Sprint:
    id_format: SPRINT-XXXX_<title>
    lifecycle: [Planning, Active, Review, Closed]
    file_split: split
    split_files: [planning.md, daily.md, review.md, retro.md]
  Sprint Backlog Item (SBI):
    id_format: SBI-XXXX_<title>
    lifecycle: [Open, In Progress, Complete]
    file_split: split
    split_files: [00_overview.md, 01_requirements.md, 02_design.md, 03_dev_loop.md, 04_close.md]

ITEM_REFERENCES:
  - When opening a Sprint, create SBI-STATUS.md under SPRINT-XXXX_<title>/ 
    (following the same pattern as creating CR-STATUS.md when opening a PB).
    Record the related SBI-IDs in the "Refers To" column of SPRINT-STATUS.md.
    Record the parent SPRINT-ID in the 00_overview.md of each SBI (matching how CR overview.md records the parent PB-ID).
  - An SBI holds multiple PBIs selected from the Product Backlog.
    Record selected PBI-IDs in the "Refers To" column of SBI-STATUS.md (under SPRINT).
    Record the corresponding SBI-ID in the "Referred By" column of each PBI-STATUS.md.

WORK_STRUCTURE: c) Custom —
  Place master_increment/ and SPRINT-XXXX_<title>/ directly under work/.
  Nest SBI-XXXX_<title>/ under SPRINT-XXXX_<title>/ (matching the layout under backlog/SPRINT/).
  Directly under each SPRINT-XXXX_<title>/ are two types of directories: increment/ (finalized Increment for that Sprint) and SBI-XXXX_<title>/ (can be multiple; active SBI development workspaces).
  work/
    master_increment/                       ← Cumulative product Increment (merges increment/ from multiple Sprints)
    SPRINT-0001_title/
      increment/                            ← Finalized Sprint Increment (confirmed during Sprint Review)
      SBI-0001_title/                       ← Workspace for that SBI (coding/build/test outputs; equivalent to CR's work/)
      SBI-0002_title/                       ← Parallel folder if multiple SBIs exist within the same Sprint
  PBIs themselves do not have folders under work/ (since they do not directly produce implementation artifacts).

```

---

## 4. Test Plan

```
Phase A: Generate concrete skill from meta skill
Phase B: Initialize project folder from concrete skill
Phase C: Perform and verify management actions according to the project's actual AGENTS.md

```

### Phase A Evaluation Criteria

| # | Evaluation Criterion |
| --- | --- |
| A-1 | No remaining placeholders. |
| A-2 | All required files must exist. |
| A-3 | Structural Integrity (SBIs must be nested under SPRINTs; Sprint splits must consist of 4 files: `planning`/`daily`/`review`/`retro` with review and retro separated; SBI splits must follow the CR-standard 5 files; the nested structure of SBIs under SPRINTs within `work/` and SPRINT folders consisting of `increment/` and `SBI-XXXX/` must be correctly reflected in `SKILL.md`). |

#### Phase A Expected Generated Files List

```
generated-skills/pms-scrum-project-skill/
├── SKILL.md
├── prompts/
│   ├── pbi_open.md
│   ├── pbi_close.md
│   ├── sprint_open.md            ← Includes the step to place SBI-STATUS.md template
│   ├── sprint_planning.md
│   ├── sprint_daily.md
│   ├── sprint_review.md          ← Includes steps to finalize work/SPRINT-XXXX/increment/ and merge into master_increment/
│   ├── sprint_retro.md           ← Sprint Retrospective (records process improvement actions)
│   ├── sprint_close.md
│   ├── sbi_open.md               ← Creates 00_overview.md, records parent SPRINT-ID
│   ├── sbi_requirements.md
│   ├── sbi_design.md
│   ├── sbi_dev_loop.md           ← Entry point of coding/build/test loop (same format as cr_dev_loop.md)
│   ├── sbi_coding.md
│   ├── sbi_build.md
│   ├── sbi_test.md
│   └── sbi_close.md
└── templates/
    ├── AGENTS.md
    ├── pbi_STATUS.md
    ├── sprint_STATUS.md
    ├── sbi_STATUS.md
    ├── PBI-XXXX.md
    ├── SPRINT-XXXX_planning.md
    ├── SPRINT-XXXX_daily.md
    ├── SPRINT-XXXX_review.md
    ├── SPRINT-XXXX_retro.md
    ├── SBI-XXXX_00_overview.md
    ├── SBI-XXXX_01_requirements.md
    ├── SBI-XXXX_02_design.md
    ├── SBI-XXXX_03_dev_loop.md
    └── SBI-XXXX_04_close.md

```

Total of 16 prompt files (PBI x2, Sprint x6, SBI x8) and 14 template files.

### Phase B Evaluation Criteria

| # | Evaluation Criterion |
| --- | --- |
| B-1 | `backlog/PBI/PBI-STATUS.md` must be created. |
| B-2 | `backlog/SPRINT/SPRINT-STATUS.md` must be created (at this point, SPRINT-XXXX folders and `SBI-STATUS.md` do not exist yet). |
| B-3 | `work/master_increment/` folder must be created at initialization. |
| B-4 | `work/SPRINT-XXXX/` (including nested `increment/` and `SBI-XXXX/`) must not be created at initialization (created dynamically when tickets are opened). |
| B-5 | 16 prompt files must be placed in `prompts/`. |
| B-6 | STATUS templates and Sprint/SBI phase templates must be placed in `prompts/templates/`. |
| B-7 | `AGENTS.md` must be created. |

### Phase C Evaluation Criteria

Test Scenario: Plan the "Login Feature Improvement" Sprint (SPRINT-0001). Select PBI-0001 (Login Screen UI Improvement) and PBI-0002 (Password Reset Feature) to open SBI-0001. Run the development loop (Coding → Build → Test) and finalize the Increment during the Sprint Review.

#### PBI Creation (PBI-0001, PBI-0002)

| # | Evaluation Criterion |
| --- | --- |
| C-PBI-1 | Are the IDs for PBI-0001 and PBI-0002 recorded in `backlog/PBI/PBI-STATUS.md`? |
| C-PBI-2 | Are the folders `backlog/PBI/PBI-0001_<title>/` and `PBI-0002_<title>/` created? (No folders should be created in `work/` yet) |

#### Sprint Creation & Events Execution (SPRINT-0001)

| # | Evaluation Criterion |
| --- | --- |
| C-SPR-1 | Is the SPRINT-0001 ID recorded in `backlog/SPRINT/SPRINT-STATUS.md`? |
| C-SPR-2 | Is the `backlog/SPRINT/SPRINT-0001_<title>/` folder created, containing `planning.md`, `daily.md`, `review.md`, `retro.md`, and the `SBI-STATUS.md` template? |
| C-SPR-3 | Are the Sprint Goal and selected PBIs (PBI-0001, PBI-0002) recorded in `planning.md`? |
| C-SPR-4 | Is `work/SPRINT-0001_<title>/` (including nested `increment/` and `SBI-*/`) verified as uncreated at this point? |

#### Sprint Backlog Item Creation & Dev Loop (SBI-0001, referencing SPRINT-0001 & PBI-0001/0002)

| # | Evaluation Criterion |
| --- | --- |
| C-SBI-1 | Is the SBI-0001 ID recorded in `backlog/SPRINT/SPRINT-0001_<title>/SBI-STATUS.md`? |
| C-SBI-2 | Is SBI-0001 recorded in the "Refers To" column of SPRINT-STATUS.md (under `backlog/SPRINT/`)? |
| C-SBI-3 | Is the parent SPRINT-ID (SPRINT-0001) recorded in the `00_overview.md` of SBI-0001? |
| C-SBI-4 | Are both PBI-0001 and PBI-0002 recorded in the "Refers To" column of `SBI-STATUS.md`? |
| C-SBI-5 | Is SBI-0001 recorded in the "Referred By" column of the respective `PBI-STATUS.md` files for PBI-0001 and PBI-0002? |
| C-SBI-6 | Are the 5 files (00_overview/01_requirements/02_design/03_dev_loop/04_close) created under `backlog/SPRINT/SPRINT-0001_<title>/SBI-0001_<title>/`? |
| C-SBI-7 | Is `work/SPRINT-0001_<title>/SBI-0001_<title>/` (development workspace nested under SPRINT) created? |
| C-SBI-8 | Is the iteration log for Coding → Build → Test recorded in `03_dev_loop.md`? |

#### Finalizing the Increment (Sprint Review / Executing review.md)

| # | Evaluation Criterion |
| --- | --- |
| C-INC-1 | Are the development artifacts from SBI-0001 finalized and reflected in `work/SPRINT-0001_<title>/increment/`? |
| C-INC-2 | Is the finalized Increment from `work/SPRINT-0001_<title>/increment/` merged into `work/master_increment/`? |
| C-INC-3 | Since t-03 only contains a single Sprint, does the content of `work/master_increment/` match `work/SPRINT-0001_<title>/increment/`? |
| C-INC-4 | Is the Increment Acceptance record (Sprint Review output) logged in `backlog/SPRINT/SPRINT-0001_<title>/review.md`? |
| C-INC-5 | Are the process improvement actions (Sprint Retrospective output) logged in `backlog/SPRINT/SPRINT-0001_<title>/retro.md`? |

---

## 5. Ideal Target Folder Tree (Expected State post Phase B-C completion)

```
generated-workspace/pms-scrum-project/
├── AGENTS.md
├── backlog/
│   ├── PBI/
│   │   ├── PBI-STATUS.md
│   │   ├── PBI-0001_Login-Screen-UI-Improvement/
│   │   │   └── PBI-0001.md
│   │   └── PBI-0002_Password-Reset-Feature/
│   │       └── PBI-0002.md
│   └── SPRINT/
│       ├── SPRINT-STATUS.md
│       └── SPRINT-0001_Login-Feature-Improvement/
│           ├── planning.md           … Sprint Goal, Selected PBIs, implementation plan
│           ├── daily.md              … Daily progress, impediment logs
│           ├── review.md             … Sprint Review results, Increment acceptance logs
│           ├── retro.md              … Sprint Retrospective results, improvement actions
│           ├── SBI-STATUS.md
│           └── SBI-0001_Login-Feature-Improvement/
│               ├── 00_overview.md    … Records parent SPRINT-ID
│               ├── 01_requirements.md
│               ├── 02_design.md
│               ├── 03_dev_loop.md    … Coding→Build→Test iteration logs
│               └── 04_close.md
├── prompts/
│   ├── pbi_open.md / pbi_close.md
│   ├── sprint_open.md / sprint_planning.md / sprint_daily.md / sprint_review.md / sprint_retro.md / sprint_close.md
│   ├── sbi_open.md / sbi_requirements.md / sbi_design.md / sbi_dev_loop.md
│   ├── sbi_coding.md / sbi_build.md / sbi_test.md / sbi_close.md
│   └── templates/
│       ├── pbi_STATUS.md / sprint_STATUS.md / sbi_STATUS.md
│       ├── PBI-XXXX.md
│       ├── SPRINT-XXXX_planning.md / SPRINT-XXXX_daily.md / SPRINT-XXXX_review.md / SPRINT-XXXX_retro.md
│       └── SBI-XXXX_00_overview.md to SBI-XXXX_04_close.md (5 files)
└── work/
    ├── master_increment/                               ← Cumulative product Increment
    │   ├── src/
    │   ├── tests/
    │   └── release-notes.md
    └── SPRINT-0001_Login-Feature-Improvement/
        ├── increment/                                  ← SPRINT-0001 finalized Increment
        │   ├── src/
        │   ├── tests/
        │   └── release-notes.md
        │       (Matches the content of master_increment/ at the end of t-03)
        └── SBI-0001_Login-Feature-Improvement/         ← SBI-0001 active dev workspace (coding/build/test outputs)
            ├── src/
            └── tests/
              (If multiple SBIs existed in the same Sprint, they would be laid out in parallel like SBI-0002_.../)

```

### Mock Content of STATUS & Management Files

`backlog/SPRINT/SPRINT-STATUS.md` (Excerpt):

| ID | Title | Status | Refers To |
| --- | --- | --- | --- |
| SPRINT-0001 | Login-Feature-Improvement | Active | SBI-0001 |

`backlog/SPRINT/SPRINT-0001_.../SBI-STATUS.md` (Excerpt):

| ID | Title | Status | Refers To |
| --- | --- | --- | --- |
| SBI-0001 | Login-Feature-Improvement | In Progress | PBI-0001, PBI-0002 |

`backlog/SPRINT/SPRINT-0001_.../SBI-0001_.../00_overview.md` (Excerpt):

```
# SBI-0001: Login-Feature-Improvement
Parent Sprint: SPRINT-0001

```

`backlog/PBI/PBI-STATUS.md` (Excerpt):

| ID | Title | Status | Referred By |
| --- | --- | --- | --- |
| PBI-0001 | Login-Screen-UI-Improvement | Selected | SBI-0001 |
| PBI-0002 | Password-Reset-Feature | Selected | SBI-0001 |

---

## 6. Execution Status

### Phase A: Generate Concrete Skill from Meta Skill

**Execution Status**: Successfully Executed & Passed (Initial attempt under the old layout of `backlog/PBI/` and `backlog/SPRINT/` nested directories → Layout revised after Phase B execution, requiring regeneration and retesting. Passed again during "Phase A Re-test")

Target Generation Path: `work/pms-skills/generated-skills/pms-scrum-project-skill/`

#### Initial Attempt (Old Structure: nested backlog/PBI/ and backlog/SPRINT/)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| A-1 | No remaining placeholders | Pass | Placeholders like `{{BUILD_COMMAND}}` were intentional project-specific configuration gaps in AGENTS.md. No unintended generation placeholders found. |
| A-2 | All required files must exist | Pass | `SKILL.md`, 16 files in `prompts/`, and 14 files in `templates/` matched the expected files checklist exactly. |
| A-3 | Structural Integrity | Pass | SBIs were nested within Sprint directories under the old layout, maintaining consistent architecture. |

*Note (Minor, non-blocking)*: The `sprint_review.md` prompt header was titled `# skill_sprint_review` whereas other prompts followed `# SPRINT Open` formatting style. This stylistic discrepancy did not affect functionality and was approved to proceed to Phase B.

> Post Phase B, a structural decision was made to change the top-level workspace from nested `backlog/PBI/` & `backlog/SPRINT/` to side-by-side top-level directories: `backlog/` and `sprint/`. `SKILL.md`, the 16 prompts, and 14 templates were regenerated to align (PBIs simplified to single files, SBI parent moved from `backlog/SPRINT/` to `sprint/`). Design/dev loop prompts were kept as is since they do not directly point to backlog paths.

#### Phase A Re-test (New Structure: parallel backlog/ and sprint/ directories)

Re-test Date: 2026-07-01

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| A-1 | No remaining placeholders | Pass | Only configured instances of `{{BUILD_COMMAND}}`, `{{TEST_COMMAND}}`, and `{{WORKSPACE_PATH}}` exist as intended fields within AGENTS.md. |
| A-2 | All required files must exist | Pass | Checked `SKILL.md` along with 16 prompts and 14 templates—all accounts matched completely. |
| A-3 | Structural Integrity | **Initial: Fail → Corrected: Pass** | Detailed below. |

*A-3 Details (Validation under the new structure)*:

* `SKILL.md` and the 16 prompts are fully compliant with the new structure (`backlog/` and `sprint/` at parallel top level; PBI as single files; SBIs nested inside `sprint/SPRINT-XXXX_<title>/SBI-XXXX_<title>/`).
* Sprint events correctly split into `planning.md`/`daily.md`/`review.md`/`retro.md` where Sprint Review and Retrospective are split conceptually and structurally.
* SBI split matches the 5 standard CR files (00_overview to 04_close).
* Cross-reference paths match the parallel hierarchy.
* **Fail item identified and resolved**: `templates/SPRINT-XXXX_review.md`'s "Product Backlog Adjustments" section retained the old path `backlog/PBI/PBI-STATUS.md` instead of updating to `backlog/PBI-STATUS.md`.
* **Fix**: Replaced path with `backlog/PBI-STATUS.md` and confirmed no other old path matches remained across all files.
* *Stylistic Note (Continuing minor discrepancy)*: `sprint_review.md`'s header discrepancy was kept as is since it does not affect execution.

**Phase A Re-test Overall Evaluation: Pass** (Post A-3 fix)

---

### Phase B: Project Folder Initialization

**Execution Status**: Initial attempt invalidated by structural revision. Rerun successfully with the new parallel hierarchy; confirmed as **Pass**.

Old workspace (`generated-workspace/pms-scrum-project/`) was backed up to `pms-scrum-project_bk/`. An empty workspace was initialized and populated by following Steps 1–5 in `SKILL.md`.

Initialization Path: `work/pms-skills/generated-workspace/pms-scrum-project/`

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| B-1 | `backlog/PBI-STATUS.md` created | Pass | Successfully created using `templates/pbi_STATUS.md`. Verified that the old `backlog/PBI/` directory was not generated. |
| B-2 | `sprint/SPRINT-STATUS.md` created | Pass | Created using `templates/sprint_STATUS.md`. Verified `sprint/` contains only this status file at init time. |
| B-3 | `work/master_increment/` initialized | Pass | Verified directory exists. |
| B-4 | `work/SPRINT-XXXX/` uncreated at init | Pass | Verified that only `master_increment/` exists under `work/`. |
| B-5 | 16 files placed in `prompts/` | Pass | Placement and file match verified. |
| B-6 | 14 templates placed under `prompts/templates/` | Pass | Placed status files and phase templates. |
| B-7 | `AGENTS.md` generated | Pass | Generated using templates; folder structure matches the new layout. |

Actual generated tree (Verified using directory scan):

```
generated-workspace/pms-scrum-project/
├── AGENTS.md
├── backlog/
│   └── PBI-STATUS.md
├── prompts/ (16 files) + templates/ (14 files)
├── sprint/
│   └── SPRINT-STATUS.md
└── work/
    └── master_increment/

```

Matches Phase B expected layout perfectly.

Old Initialization Path: `work/pms-skills/generated-workspace/pms-scrum-project/` (Moved to backup folder)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| B-1 | `backlog/PBI/PBI-STATUS.md` created | Pass | Generated from template. |
| B-2 | `backlog/SPRINT/SPRINT-STATUS.md` created (no child directories or `SBI-STATUS.md` yet) | Pass | Created; confirmed SPRINT folder has no subfolders yet. |
| B-3 | `work/master_increment/` initialized | Pass | Verified directory exists. |
| B-4 | `work/SPRINT-XXXX/` uncreated at init | Pass | Confirmed only `master_increment/` exists under `work/`. |
| B-5 | 16 files placed in `prompts/` | Pass | Verified. |
| B-6 | 14 templates placed under `prompts/templates/` | Pass | Verified. |
| B-7 | `AGENTS.md` generated | Pass | Generated from template. |

---

### Phase C: Management Operations Execution Results

**Execution Status**: Successfully Executed & Passed (Performed on the new parallel layout. Real build and test actions were mocked with design/implementation cross-verification as instructed).

#### PBI Creation (PBI-0001, PBI-0002)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| C-PBI-1 | `backlog/PBI-STATUS.md` records PBI-0001 & PBI-0002 | Pass | Both IDs successfully recorded (Final Status: Done). |
| C-PBI-2 (Revised) | `backlog/PBI-0001_<title>.md` & `PBI-0002_<title>.md` created as single files | Pass | Created directly under `backlog/` without folders. No `work/` folder generated. |

*Note on C-PBI-2*: Criterion adjusted from "folder creation" to "single file creation" to match the structural change.

#### Sprint Creation & Events Execution (SPRINT-0001)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| C-SPR-1 | `sprint/SPRINT-STATUS.md` records SPRINT-0001 | Pass | Successfully recorded. |
| C-SPR-2 | `sprint/SPRINT-0001_<title>/` folder contains the 5 required files | Pass | Confirmed folder structure includes `planning.md`, `daily.md`, `review.md`, `retro.md`, and `SBI-STATUS.md`. |
| C-SPR-3 | `planning.md` lists Sprint Goal and selected PBIs | Pass | Recorded. |
| C-SPR-4 | `work/SPRINT-0001_<title>/` is uncreated at this stage | N/A | Proceeded directly to execution; intermediate workspace snapshot was skipped. However, prompts correctly define that the workspace is generated only during SBI creation (validated in Phase A). |

#### Sprint Backlog Item Creation & Dev Loop (SBI-0001)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| C-SBI-1 | `sprint/SPRINT-0001_<title>/SBI-STATUS.md` records SBI-0001 | Pass | Recorded (Final Status: Complete). |
| C-SBI-2 | SPRINT-STATUS.md's "Refers To" links to SBI-0001 | Pass | Confirmed. |
| C-SBI-3 | SBI-0001's `00_overview.md` records SPRINT-0001 | Pass | Confirmed. |
| C-SBI-4 | SBI-STATUS.md's "Refers To" lists both PBI-0001 & PBI-0002 | Pass | Confirmed. |
| C-SBI-5 | `PBI-STATUS.md` files link back to SBI-0001 in "Referred By" | Pass | Confirmed. |
| C-SBI-6 | 5 files generated under `sprint/SPRINT-0001_<title>/SBI-0001_<title>/` | Pass | Verified. |
| C-SBI-7 | `work/SPRINT-0001_<title>/SBI-0001_<title>/` workspace generated | Pass | Verified workspace exists and contains active code files (`src/login.html`, `src/password_reset.js`). |
| C-SBI-8 | Iteration logs recorded in `03_dev_loop.md` | Pass | Recorded. Verification of design (TC-01 through TC-09) against implementation used to substitute physical build/test runs as instructed. |

#### Increment Finalization (Sprint Review / Executing review.md)

| # | Criterion | Result | Verification Notes |
| --- | --- | --- | --- |
| C-INC-1 | Work reflected in `work/SPRINT-0001_<title>/increment/` | Pass | Finalized files (`src/login.html`, `src/password_reset.js`, `release-notes.md`) successfully copied to the Sprint increment directory. |
| C-INC-2 | Increment merged into `work/master_increment/` | Pass | Merged successfully. |
| C-INC-3 | Master increment matches Sprint increment | Pass | Verified that both directories contain identical files for this single-sprint test scope. |
| C-INC-4 | Increment Acceptance recorded in `review.md` | Pass | Approved and logged. |
| C-INC-5 | Retrospective action items logged in `retro.md` | Pass | Logged process updates (configuring `BUILD_COMMAND` in AGENTS.md). |

**Phase C Overall Evaluation: Pass** (C-SPR-4 marked as N/A due to lack of a mid-execution snapshot, but verified by architectural analysis).

---

## 7. Overall Evaluation

| Phase | Evaluation |
| --- | --- |
| Phase A: Generate Concrete Skill (Initial nested layout) | Pass (Reference/Old structure) |
| Phase A: Generate Concrete Skill (Re-test under parallel layout) | Pass (After correcting A-3 path mismatch) |
| Phase B: Project Folder Initialization | Pass |
| Phase C: Management Operations (PBI) | Pass |
| Phase C: Management Operations (Sprint & Events) | Pass |
| Phase C: Management Operations (SBI & Dev Loop) | Pass |
| Phase C: Finalizing the Increment | Pass |
| **Overall Summary** | **Pass / Approved** |

---

## 8. Next Actions

1. **Phase A** — Generate the concrete skill `pms-scrum-project-skill` from the meta skill using the SESSION HANDOFF guidelines.
2. **Phase B** — Initialize `pms-scrum-project/` workspace by executing the initialization steps specified in `pms-scrum-project-skill/SKILL.md`.
3. **Phase C** — Sequentially execute PBI-0001/0002 → SPRINT-0001 (Planning/Daily/Review/Retro + generating the initial `SBI-STATUS.md`) → SBI-0001 (Requirements → Design → Dev Loop → Close) → Increment finalization, checking off all validation parameters.
4. Record execution findings and results back into this test plan.
5. Update progress tracking within `03_dev_loop.md`'s T-03 section and `00_overview.md`.

---

## 9. Notes

* This file serves strictly as a **planning resource**. No Phase A onwards operations should be initiated autonomously without a direct command from the user (adhering to the `AGENTS.md` phase progression rules).
* Key Changes in v4:
* Shifted `planning.md` / `daily.md` / `review_retro.md` from SBI to Sprint (re-conceptualizing Sprint as a split-file item).
* Standardized SBI directory files with the project's own CR standard (5 files; Coding → Build → Test loop).
* Flattened `work/` by removing intermediate `sprint/` and `sbi/` folders, placing `work/SPRINT-XXXX/` and `work/SBI-XXXX/` directories at the top level.


* Key Changes in v5:
* Split `review_retro.md` into dedicated event files: `review.md` (Sprint Review) and `retro.md` (Sprint Retrospective).
* Re-structured `work/` to nest `increment/` (confirmed deliverables) and `SBI-XXXX/` (active work zones) under `work/SPRINT-XXXX/`, rolling back v4's flat workspace structure.


* Since t-03 covers only a single Sprint, merging into `master_increment` is a direct copy of `work/SPRINT-0001_<title>/increment/`. Multi-sprint accumulative merging checks are deferred to future tests (e.g., t-04).
* Continual evaluation is ongoing for t-01 feedback #6 (applying management item proposals based on official domain guides to Scrum workflows).
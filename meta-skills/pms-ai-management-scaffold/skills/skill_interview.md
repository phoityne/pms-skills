# skill_interview — Phase 1: Management Structure Interview

## Role

Collect all information needed to generate a concrete skill set
by conducting a structured interview about the target management domain.

---

## Interview Order

```
Step 1: Establish the list of management item types
Step 2: Confirm inter-item references and relationships
Step 3: Confirm management folder name and structure
Step 4: Confirm work/ folder structure
Step 5: Confirm output path for the generated skill set
```

---

## Step 1: Establish the Management Item Types

First, ask the user to name the target management domain, then
**proactively present the typical management items for that domain**
based on general knowledge, and ask the user to confirm or add to the list.

### Step 1-A: Identify the domain and present typical items

```
"What management domain are you targeting?
 Examples: Scrum, ITSM, V-model development, Kanban, PMI-style PM, Software Project, ..."
```

Once the domain is identified, present the typical management items for that domain.
**If an official guide, standard, or specification exists for the domain
(e.g. Scrum Guide, ITIL, PMBOK, ISO/IEC standards), base the proposal on that
authoritative source — not on informal conventions or tool-specific terminology.**
For each item, include:
- **What it manages** (brief explanation in the user's context)
- **Typical management attributes** (e.g. story points, velocity, priority, severity)
- **Suggested file-split pattern** (simple or split)
- **Source** (the authoritative reference if applicable)

Example presentation for Scrum (based on the **Scrum Guide 2020**):

```
"For Scrum, the Scrum Guide 2020 defines the following artifacts and events
as the core management items. Epic/Story/Task are NOT part of the Scrum Guide
and are tool-specific extensions — they are not proposed by default.

  Product Backlog Item (PBI)
    - What it manages: A single ordered entry in the Product Backlog
      representing work toward the Product Goal
    - Typical attributes: description, order (priority), estimate (story points
      or size), acceptance criteria, status
    - Source: Scrum Guide 2020 — Product Backlog
    - Suggested: simple

  Sprint
    - What it manages: A time-boxed iteration (≤ 1 month) containing all
      Scrum events and producing a usable Increment
    - Typical attributes: sprint goal, start date, end date, length (days),
      status
    - Source: Scrum Guide 2020 — The Sprint
    - Suggested: simple

  Sprint Backlog
    - What it manages: The Sprint Goal, the selected PBIs, and the plan
      for delivering the Increment; includes sprint-level metrics
    - Typical attributes: sprint goal, selected PBI list, velocity
      (planned / actual story points), burndown data, daily progress notes,
      impediments
    - Source: Scrum Guide 2020 — Sprint Backlog
    - Suggested: split (planning / daily / review-retro)

  Increment
    - What it manages: The sum of all completed PBIs that meet the
      Definition of Done, delivered at the end of the Sprint
    - Typical attributes: version/tag, Definition of Done checklist,
      release notes, stakeholder review outcome
    - Source: Scrum Guide 2020 — Increment
    - Suggested: simple

 Are there any items missing or any attributes you would like to add or change?
 (Note: If your team uses Epic/Story/Task as extensions beyond the Scrum Guide,
  please let me know and I will add them.)"
```

Adapt the presentation to the actual domain and its authoritative source.
The goal is to ensure the user does not miss important items or attributes
due to lack of template knowledge, while keeping the proposal grounded in
recognized standards rather than informal conventions.

### Step 1-B: Confirm file-split patterns

After the item list is confirmed, present the split options and confirm:

```
"For each item, please confirm the file organization:

   Simple (single file):
     A single STATUS file manages all items of this type.
     Example: INC-STATUS.md tracks all Incidents.

   Split (multiple files per item):
     Each item has its own folder with multiple management files.
     Example: Each CR has its own folder containing:
       overview.md / requirements.md / design.md / dev_loop.md / close.md

 Based on our discussion, I suggest:
   <Item A> — simple
   <Item B> — split: <file1> / <file2> / ...

 Does this look correct?"
```

Present the collected item list and file-split patterns to the user and obtain confirmation.

After confirmation, ask the following for each item type:

```
"What are the lifecycle states (state transitions) of <item>?
 Example: Open → In Progress → Closed"

"What is the ID format for <item>?
 The standard pattern is <PREFIX>-XXXX_<SUBJECT>.
 Examples:
   INC-XXXX_<title>   (4-digit number + subject folder name)
   CR-XXXX            (4-digit number only, no subject)
 Please describe the prefix, digit count, and whether a subject suffix is used."
```

---

## Step 2: Confirm Inter-Item References and Relationships

```
"Are there any references or relationships between management item types?
 Note: entry points (triggers) can be multiple — e.g. a change can be
 triggered by an incident, a problem, or a proactive improvement request.

 Examples:
   - PB-STATUS.md records related CR IDs; each CR records its parent PB-ID
   - A repeated Incident triggers creation of a Problem
   - Completion of a Change triggers creation of a PIR
 If none, answer 'none'."
```

---

## Step 3: Confirm Management Folder Name and Structure

```
"What is the name of the root folder where management items are stored?
 Example: backlog/  or  tickets/  or  issues/

 How is it structured internally?
   a) One subfolder per item type  ← RECOMMENDED
      Each item type gets its own subfolder containing its STATUS file and item folders.
      Example:
        tickets/
          INC/
            INC-STATUS.md
            INC-0001_title/
            INC-0002_title/
          PRB/
            PRB-STATUS.md
            PRB-0001_title/
          CHG/
            CHG-STATUS.md
            CHG-0001_title/
   b) One STATUS file per item type at the root, items stored flat
      Example:
        tickets/
          INC-STATUS.md
          INC-0001_title/
          INC-0002_title/
          PRB-STATUS.md
          PRB-0001_title/
   c) Custom (describe freely)"
```

---

## Step 4: Confirm work/ Folder Structure

work/ is mandatory. Interview to determine its internal structure.

```
"What should the structure of the work/ folder look like?
 Choose one of the following, or describe a custom structure:
   a) One subfolder per item type, mirroring the management folder structure  ← RECOMMENDED
      Each item type gets its own subfolder, and each item has a dedicated work folder inside it.
      ITSM example:
        work/
          INC/
            INC-0001_title/
          PRB/
            PRB-0001_title/
          CHG/
            CHG-0001_title/
   b) Flat per item (one folder per management item, all item types mixed at work/ root)
      ITSM example: work/INC-0001_title/  work/PRB-0001_title/  work/CHG-0001_title/
      Codebase example: one PB-level folder containing the full dev environment
        (library, app, etc.) for that PB. This project's own work/ layout
        (c:/work/haskell/pms-local/work/) follows this pattern.
   c) One folder per codebase (e.g. work/app/, work/lib/)
   d) Flat (files placed directly under work/)
   e) Custom (describe freely)"
```

---

## Step 5: Confirm Output Path

```
"Where should the generated skill set be saved?
 Example: ./  or  /path/to/project/"
```

---

## Session Handoff Format (passed to Phase 2)

After the interview is complete, organize the results in the following format
and obtain user confirmation before passing to Phase 2.

```
OUTPUT_PATH: <output path>

MANAGEMENT_ROOT_FOLDER: <e.g. backlog/>
MANAGEMENT_FOLDER_STRUCTURE: <a/b/c or custom description>

MANAGEMENT_ITEMS:
  <ITEM_A>:                          # e.g. Incident
    id_format: <e.g. INC-XXXX_<title>>
    lifecycle: [State1, State2, State3]
    file_split: simple
  <ITEM_B>:                          # e.g. Change
    id_format: <e.g. CHG-XXXX_<title>>
    lifecycle: [State1, State2, State3]
    file_split: split
    split_files: [overview.md, assessment.md, implementation.md, close.md]

ITEM_REFERENCES:
  - <reference description 1>        # e.g. "INC-STATUS records related PRB-ID"
  - <reference description 2>
  # leave empty if none

WORK_STRUCTURE: <a/b/c/d or custom description>
```

---

## Notes

- Wait for the user's response after each step. Do not batch questions together.
- Use the user's own terminology for management item names (phase, stage, ticket, etc.).
- Management items are independent. They relate to each other through references, not parent-child hierarchy.
- **When an official guide or standard exists for the domain (e.g. Scrum Guide, ITIL, PMBOK,
  ISO/IEC standards), always base the proposed management items on that authoritative source.
  Do not default to tool-specific or informal conventions (e.g. do not propose Epic/Story/Task
  for Scrum when the Scrum Guide defines PBI/Sprint/Sprint Backlog/Increment).
  Clearly state the source in the proposal so the user can verify it.**
- After the interview, organize results in the session handoff format, obtain user confirmation, then proceed to Phase 2.

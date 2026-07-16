# SBI Open

## Steps

1. Refer to `sprint/SPRINT-XXXX_<title>/SBI-STATUS.md` (of the parent
   Sprint) and confirm the next SBI-XXXX_<title>.
2. Referring to `planning.md` of the parent Sprint and `backlog/PBI-STATUS.md`,
   identify which PBI(s) this SBI will realize.
3. ⚠️ **Confirmation required**: Summarize the item to open (selected PBIs,
   goal), then ask: "Shall we open SBI-XXXX_<title>?" — wait for approval
   before proceeding.
4. Update `sprint/SPRINT-XXXX_<title>/SBI-STATUS.md`: set status to
   **Open**, and record the Work Folder path
   (`work/SPRINT-XXXX_<title>/SBI-XXXX_<title>/`).
5. Create the SBI folder: `sprint/SPRINT-XXXX_<title>/SBI-XXXX_<title>/`
6. Create the split management files inside the SBI folder using templates
   from `prompts/templates/`:
   - `.../SBI-XXXX_<title>/00_overview.md`   ← from `SBI-XXXX_00_overview.md`
   - `.../SBI-XXXX_<title>/01_requirements.md` ← from `SBI-XXXX_01_requirements.md`
   - `.../SBI-XXXX_<title>/02_design.md`       ← from `SBI-XXXX_02_design.md`
   - `.../SBI-XXXX_<title>/03_dev_loop.md`     ← from `SBI-XXXX_03_dev_loop.md`
   - `.../SBI-XXXX_<title>/04_close.md`        ← from `SBI-XXXX_04_close.md`
7. Record the parent SPRINT-ID in `00_overview.md` (Parent Sprint field).
8. Create the work folder for this item: `work/SPRINT-XXXX_<title>/SBI-XXXX_<title>/`
   (this also brings `work/SPRINT-XXXX_<title>/` into existence if it does not
   already exist).
9. Update cross-references in related STATUS files:
   - In `sprint/SPRINT-STATUS.md`: add this SBI's ID to the
     `Refers To` column of the parent Sprint.
   - In `sprint/SPRINT-XXXX_<title>/SBI-STATUS.md`: record the parent
     SPRINT-ID in the `Referred By` column of this SBI, and record every
     selected PBI-ID (multiple allowed) in the `Refers To` column of this SBI.
   - In `backlog/PBI-STATUS.md`: for every selected PBI, add this SBI's ID
     to its `Referred By` column, and update its status to **Selected**.

## Initial State

Open with the first state of the lifecycle: `Open → In Progress → Complete`

## Notes

- Steps 4, 6, 7, 8, and 9 are mandatory — do not skip even if the item appears simple.
- An SBI may select more than one PBI; record all of them.
- After opening, proceed to `prompts/sbi_requirements.md`.

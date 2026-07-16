# CR Open

## Steps

1. Refer to `backlog/<PB-XXXX_title>/CR-STATUS.md` and confirm the next CR-XXXX_<title>.
2. ⚠️ **Confirmation required**: Summarize the item to open, then ask:
   "Shall we open CR-XXXX_<title>?" — wait for approval before proceeding.
3. Update `backlog/<PB-XXXX_title>/CR-STATUS.md`: set status to **In Progress**, and record the Work Folder path (CR shares the parent PB work folder `work/<PB-XXXX_title>/`).
4. Create the CR folder: `backlog/<PB-XXXX_title>/CR-XXXX_<title>/`
5. Create split phase files inside the CR folder using templates from `prompts/templates/`:
   - `backlog/<PB-XXXX_title>/CR-XXXX_<title>/overview.md`  ← from `CR-XXXX_overview.md`
   - `backlog/<PB-XXXX_title>/CR-XXXX_<title>/requirements.md`  ← from `CR-XXXX_requirements.md`
   - `backlog/<PB-XXXX_title>/CR-XXXX_<title>/design.md`  ← from `CR-XXXX_design.md`
   - `backlog/<PB-XXXX_title>/CR-XXXX_<title>/dev_loop.md`  ← from `CR-XXXX_dev_loop.md`
   - `backlog/<PB-XXXX_title>/CR-XXXX_<title>/close.md`  ← from `CR-XXXX_close.md`
6. Record the parent PB-ID in `overview.md` under the "Referred By" section.
7. Update cross-references in related STATUS files:
   - In `backlog/PB-STATUS.md`: add this CR's ID to the `Refers To` column of the parent PB.
   - In `backlog/<PB-XXXX_title>/CR-STATUS.md`: record the parent PB-ID in the `Referred By` column of this CR.

## Initial State

Open with the first state of the lifecycle: `Open → In Progress → Complete`

## Notes

- Steps 3, 6, and 7 are mandatory — do not skip even if the item appears simple.

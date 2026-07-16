# SPRINT Open

## Steps

1. Refer to `sprint/SPRINT-STATUS.md` and confirm the next SPRINT-XXXX_<title>.
2. ⚠️ **Confirmation required**: Summarize the Sprint to open (proposed Sprint
   Goal, candidate PBIs), then ask: "Shall we open SPRINT-XXXX_<title>?" —
   wait for approval before proceeding.
3. Update `sprint/SPRINT-STATUS.md`: set status to **Planning**.
4. Create the SPRINT folder: `sprint/SPRINT-XXXX_<title>/`
5. Create the split management files inside the SPRINT folder using templates
   from `prompts/templates/`:
   - `sprint/SPRINT-XXXX_<title>/planning.md` ← from `SPRINT-XXXX_planning.md`
   - `sprint/SPRINT-XXXX_<title>/daily.md`     ← from `SPRINT-XXXX_daily.md`
   - `sprint/SPRINT-XXXX_<title>/review.md`    ← from `SPRINT-XXXX_review.md`
   - `sprint/SPRINT-XXXX_<title>/retro.md`     ← from `SPRINT-XXXX_retro.md`
6. Create `sprint/SPRINT-XXXX_<title>/SBI-STATUS.md`
   using `prompts/templates/sbi_STATUS.md` as the base.
7. Update cross-references in related STATUS files:
   - This is a top-level item with no referring item type; skip cross-reference
     update. (The `Refers To` column of `SPRINT-STATUS.md` is filled in later,
     as each SBI is opened under this Sprint — see `prompts/sbi_open.md`.)
8. Proceed to Sprint Planning: read `prompts/sprint_planning.md`.

## Initial State

Open with the first state of the lifecycle: `Planning → Active → Review → Closed`

## Notes

- Steps 3, 5, and 6 are mandatory — do not skip even if the Sprint appears simple.
- No `work/` folder is created at this step. The Sprint's work area
  (`work/SPRINT-XXXX_<title>/`) comes into existence naturally once the first
  SBI is opened under it (`prompts/sbi_open.md`) or once the Increment is
  confirmed at Sprint Review (`prompts/sprint_review.md`), whichever happens
  first.

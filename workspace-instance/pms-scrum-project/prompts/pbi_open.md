# PBI Open

## Steps

1. Refer to `backlog/PBI-STATUS.md` and confirm the next PBI-XXXX_<title>.
2. ⚠️ **Confirmation required**: Summarize the item to open, then ask:
   "Shall we open PBI-XXXX_<title>?" — wait for approval before proceeding.
3. Update `backlog/PBI-STATUS.md`: set status to **Backlog**.
4. Create the PBI file: `backlog/PBI-XXXX_<title>.md`
   using `prompts/templates/PBI-XXXX.md` as the base.
   PBI is a `simple` (single-file) item — do **not** create a folder for it.

## Initial State

Open with the first state of the lifecycle: `Backlog → Refined → Selected → In Progress → Done`

## Notes

- Step 3 and 4 are mandatory — do not skip even if the item appears simple.
- A PBI has no dedicated `work/` folder (see `WORK_STRUCTURE`): it produces no
  implementation artifact directly. Implementation happens later, under the
  SBI(s) that select this PBI (`prompts/sbi_open.md`).
- `Referred By` in `backlog/PBI-STATUS.md` is filled in later, when an SBI
  selects this PBI (`prompts/sbi_open.md`).

# skill_sprint_review

## Role
Procedure for conducting Sprint Review for this Sprint: inspect the outcome
of the Sprint, confirm the Increment, and adapt the Product Backlog. Recorded
in `sprint/SPRINT-XXXX_<title>/review.md`.

## Steps

1. Read `sprint/SPRINT-XXXX_<title>/review.md` and the Sprint Goal in
   `planning.md`.
2. For each SBI under this Sprint (`SBI-STATUS.md`), confirm that
   `03_dev_loop.md` shows all Coding / Build / Test checkboxes complete and
   `04_close.md` is filled in.
3. Update `sprint/SPRINT-STATUS.md` status to **Review**.
4. **Confirm the Increment**:
   - Create `work/SPRINT-XXXX_<title>/increment/` if it does not yet exist.
   - Bring together the deliverables from every completed
     `work/SPRINT-XXXX_<title>/SBI-XXXX_<title>/` folder under this Sprint into
     `work/SPRINT-XXXX_<title>/increment/`.
5. **Merge into the cumulative Increment**:
   - Merge the contents of `work/SPRINT-XXXX_<title>/increment/` into
     `work/master_increment/`.
6. Record the Sprint Review outcome in `review.md`:
   - What was inspected / demonstrated
   - Stakeholder feedback
   - Whether the Increment was accepted
   - Any resulting changes to the Product Backlog (e.g. re-open, re-prioritize,
     or add PBIs — reflect these in `backlog/PBI-STATUS.md`)
7. ⚠️ **Confirmation required**: Ask "Sprint Review is complete and the
   Increment has been confirmed. May we proceed to Sprint Retrospective?" —
   wait for approval before continuing (`prompts/sprint_retro.md`).

## Notes
- Do not advance to the next phase without explicit user approval.
- Do not confirm the Increment for an SBI that has not passed Build and Test.
- If the Sprint contains only one SBI, `work/SPRINT-XXXX_<title>/increment/`
  will simply mirror that SBI's finished deliverables.

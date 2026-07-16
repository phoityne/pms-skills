# Development Loop

## Overview

The development loop runs **Coding → Build → Test** as one cycle, repeating
until all completion criteria are met. Refer to the sub-phase prompts for
details.

| Sub-phase | Reference |
|-----------|-----------|
| Coding | `prompts/sbi_coding.md` |
| Build | `prompts/sbi_build.md` |
| Test | `prompts/sbi_test.md` |

---

## Loop Flow

1. Perform coding and update the **Coding** checkbox in
   `SBI-XXXX_<title>/03_dev_loop.md` to `[x]`.
2. Run the build and record the result in `SBI-XXXX_<title>/03_dev_loop.md`.
   Mark **Build** `[x]` on success.
3. Run the tests and record the result in `SBI-XXXX_<title>/03_dev_loop.md`.
   Mark **Test** `[x]` on success.
4. If build or test fails, return to coding, fix the issue, and repeat the
   cycle (start a new Iteration entry).
5. When all checkboxes are complete for every test case identified in
   `02_design.md`, refer to `prompts/sbi_close.md` to close the SBI.

---

## Phase Transition Confirmation Rules

- Coding → Build: "Coding is complete. May we run `{{BUILD_COMMAND}}`?"
- Build → Test: "Build is complete. May we run `{{TEST_COMMAND}}`?"
- Test → SBI Close: "Tests are complete. May we close SBI-XXXX_<title>?"

Obtain approval at each confirmation before proceeding.

---

## Work Folder

All coding/build/test artifacts for this SBI are produced under
`work/SPRINT-XXXX_<title>/SBI-XXXX_<title>/` — the development workspace
created when this SBI was opened. Do not write development artifacts
directly under `work/SPRINT-XXXX_<title>/increment/`; that folder is
populated only at Sprint Review (`prompts/sprint_review.md`).

---

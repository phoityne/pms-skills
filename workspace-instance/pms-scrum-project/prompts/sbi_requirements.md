# Requirements Phase

## Overview

The Requirements phase defines **what to build or change** to realize this
SBI's selected PBI(s). It translates the PBI(s)' intent into concrete,
verifiable requirements before any design or coding begins.

## Steps

1. Read the selected PBI(s) at `backlog/PBI-XXXX_<title>.md` and
   the Sprint Goal in the parent Sprint's `planning.md`.
2. Write the requirement details in `SBI-XXXX_<title>/01_requirements.md`.
3. Complete the checks below and record the results in
   `SBI-XXXX_<title>/01_requirements.md`.
4. Update the SBI status in `SBI-XXXX_<title>/00_overview.md`.
5. ⚠️ **Confirmation required**: Ask "Requirements are complete. May we proceed
   to the Design phase?" and wait for approval before continuing.

---

## Requirements Checklist

### 1. Requirement Enumeration

List each requirement as `R-01`, `R-02`, ... in `01_requirements.md`, each
with a short title and a description.

### 2. Acceptance Criteria

For each requirement, define acceptance criteria that are objectively
verifiable (this becomes the basis for the Test phase).

- [ ] Every requirement has at least one acceptance criterion.
- [ ] Acceptance criteria are testable, not aspirational.

### 3. Scope Check

- [ ] Does this SBI complete on its own, or does it depend on other SBI(s)?
- [ ] Are all selected PBI(s) fully covered by these requirements, or is a
      follow-up SBI needed for the remainder?

### 4. Definition of Done Consistency Check

- [ ] These requirements are consistent with the Sprint Goal recorded in the
      parent Sprint's `planning.md`.
- [ ] If a mismatch with the Sprint Goal or a selected PBI is found, escalate
      to Sprint Planning before proceeding.

---

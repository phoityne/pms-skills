# Design Phase

## Overview

The Design phase defines **how to build or change** the structure identified
in Requirements. Record all design decisions in `SBI-XXXX_<title>/02_design.md`.

## Steps

1. Use the requirements (`R-XX`) identified in the Requirements phase as the
   basis for design.
2. Apply the checks below and record the design in `SBI-XXXX_<title>/02_design.md`.
3. ⚠️ **Confirmation required**: Ask "Design is complete. May we proceed to
   the Coding phase?" and wait for approval before continuing.

---

## Test Design

In the Design phase, define the test strategy alongside the implementation
design, and record it in `02_design.md`.

### 1. Test Strategy

- State what will be tested and at what granularity (unit, integration, E2E, etc.).
- If any scope is explicitly excluded from testing, state the reason.

### 2. Test Case Extraction

- Produce a list of test cases derived from the acceptance criteria recorded
  in `01_requirements.md`.
- Each test case must specify: **target requirement (R-XX)**, **input
  condition**, and **expected result**.

### 3. Test Perspectives

- Classify cases by perspective: normal path, error path, boundary values, etc.

---

## Design Checklist

- [ ] Every requirement (`R-XX`) maps to at least one design decision.
- [ ] Every design decision maps to at least one test case.
- [ ] Dependencies on other SBI(s) or external systems are stated explicitly.

---

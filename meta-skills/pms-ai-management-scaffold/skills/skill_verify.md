# skill_verify — Phase 3: Verification

## Role

Verify the completeness of the concrete skills generated in Phase 2 and present a completion report.

---

## Check 1: Unreplaced Placeholder Check

```
Target: All .md files under <output>
Verification: Check if any unreplaced placeholders in the {{...}} format remain
Result:
  Remnants exist → List the remaining locations by file and report to the user
  No remnants    → ✅ OK
```

---

## Check 2: Mandatory File Existence Check

```
□ <output>/SKILL.md
□ <output>/templates/AGENTS.md

□ For each management item:
    <output>/prompts/<item_lower>_open.md
    <output>/prompts/<item_lower>_close.md

□ For each management item with file_split = split:
    For each file in split_files:
      <output>/prompts/<item_lower>_<split_file_stem>.md

□ For each management item:
    <output>/templates/<item_lower>_STATUS.md

□ For each management item with file_split = simple:
    <output>/templates/<ITEM>-XXXX.md

□ For each management item with file_split = split:
    For each file in split_files:
      <output>/templates/<ITEM>-XXXX_<split_file_stem>.md
```

> Note: A generic `STATUS.md` is NOT expected. Each item type has its own
> `<item_lower>_STATUS.md`.

```
Result:
  Missing files exist → List the missing files and report to the user
  All exist           → ✅ OK
```

---

## Check 3: Structural Consistency Check

```
□ Are there references to all prompt files in SKILL.md?

□ Do the prompts/ files match the management item list from Phase 1?
    (Each item → open.md + close.md; split items → phase skill files)

□ Does the management file split pattern in templates/ match the
  file_split definitions from Phase 1?
    (simple items → single ITEM-XXXX.md stub;
     split items  → one stub per split_file)

□ Are inter-item references reflected in the relevant prompt files?
    (e.g. if INC-STATUS records related PRB-ID, does incident_close.md
     mention updating the reference?)
```

```
Result:
  Inconsistencies exist → List the inconsistent parts and report to the user
  Fully consistent      → ✅ OK
```

---

## Completion Report

```
## Generation Completion Report

### Output Destination
<OUTPUT_PATH>

### Management Items (Verified)
<List item types with lifecycle and file_split pattern>

### List of Generated Files
<List the paths of all generated files>

### Check Results
| Check | Result |
|-------|--------|
| Unreplaced Placeholders | ✅ OK / ❌ N remaining |
| Mandatory File Existence | ✅ OK / ❌ N missing |
| Structural Consistency   | ✅ OK / ❌ N inconsistencies |

### Overall Assessment
✅ Generation Complete / ❌ Revision Required
```

---

## Notes

* If any deficiencies are found, do not auto-correct them; report them to the user and seek their judgment.
* The process is not considered complete until all checks are OK.

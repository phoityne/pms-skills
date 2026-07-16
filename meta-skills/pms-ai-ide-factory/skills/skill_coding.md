# Skill: RDD Code Generation & Continuous Verification

## 1. Purpose

This skill ensures that all code written or refactored is strictly verified
against the actual compiler or interpreter before being reported as complete.

---

## 2. Language-Agnostic Coding Standards

- **Purity**: Isolate side effects from pure logic. Favor pure functions that
  are easy to test in the REPL.
- **Explicit Types**: Always declare explicit type signatures for top-level
  definitions.
- **Exhaustiveness**: Ensure all pattern matches and case branches are covered.
  Enable compiler warnings for incomplete patterns where available.
- **Immutability**: Default to immutable data structures. Introduce mutability
  only when there is a clear, justified need.

---

## 3. The RDD Loop (Strict Verification Workflow)

When instructed to write or refactor code, follow this loop without deviation:

1. **Understand Context**
   Use `[EDITOR_READ_TOOL]` or `[EDITOR_GREP_TOOL]` to read the target module
   and understand its types, imports, and structure.

2. **Modify Code**
   Use `[EDITOR_EDIT_TOOL]` to write the new logic or apply the refactoring.
   Provide the before/after diff blocks as required by the editor adapter.

3. **Immediate Validation (CRITICAL)**
   - Switch to the active REPL session via `pty-mcp-server`.
   - Execute `[CMD_RELOAD]` (or `[REPL_RELOAD_CMD]`) to reload the modified
     files.
   - Poll output with `agent-proc-read` until the REPL prompt returns.

4. **Interpret Results**
   - On **success** (e.g., "Ok, N module(s) loaded."): proceed to step 5.
   - On **error**: do NOT report completion. Go to the self-correction step.

5. **Self-Correction (Error Auto-Fix Loop)**
   1. Detect the error location using `[GHC_ERROR_PATTERN]`:
      match `<file>:<line>:<col>: error:` in the output.
   2. Jump to the error location using `[EDITOR_JUMP_CMD]`.
   3. Read surrounding context with `[EDITOR_READ_TOOL]`.
   4. Analyze the error message and determine the fix.
   5. Apply the fix with `[EDITOR_EDIT_TOOL]`.
   6. Execute `[CMD_RELOAD]` again. Return to step 4.

6. **Completion Gate**
   Only report task completion when:
   - The compiler/interpreter confirms zero errors.
   - All warnings have been reviewed using `[EDITOR_DIAG_TOOL]`.

---

## 4. Dependency Management

If a "Could not load module" or "unknown package" error appears:

1. Read the project dependency manifest with `[EDITOR_READ_TOOL]`.
2. Add the missing package with `[EDITOR_EDIT_TOOL]`.
3. Run `[UPDATE_CMD]` then `[BUILD_CMD]`.
4. After a successful build, restart the REPL with `[START_REPL]` to reload
   the environment with the newly available packages.

---

## 5. Documentation

When generating new top-level definitions, include doc-style comments
describing the purpose, parameters, and return value, following the
documentation conventions of the active language.

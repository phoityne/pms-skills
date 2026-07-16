# Skill: Haskell / Cabal RDD Code Generation & Continuous Verification

## 1. Purpose

This skill ensures that all Haskell code written or refactored in a
cabal-based project is strictly verified against GHC (and `cabal build` /
`cabal test`) before being reported as complete.

---

## 2. Haskell Coding Standards

### IO Isolation

- Keep `IO` actions at the outermost layer (e.g., `main`, Interface/Boot
  layer).
- Write business logic as pure functions in the inner layers (CoreModel).
- Do NOT embed business logic inside `do` blocks; extract it to named pure
  functions and call them from `IO`.

### Type Signatures

- Always declare explicit type signatures for all top-level definitions.
- Before using any function from a library, verify its type with
  `:type <expr>` (`[CMD_TYPE_INSPECT]`) in GHCi. Never rely on assumptions.

### Typeclass Instance Verification

- Before calling a function that requires a typeclass instance (e.g., `Eq`,
  `Ord`, `Show`, `Functor`), confirm the instance exists for the target type
  using `:info <name>` (`[CMD_INFO_INSPECT]`).

### Pattern Matching

- Ensure all pattern matches and case expressions are exhaustive.
- Enable `-Wall` (or at minimum `-Wincomplete-patterns`) in the `.cabal`
  file and treat all GHC warnings as issues to resolve before reporting
  completion.

### where vs let

- `where`: Prefer for auxiliary definitions at the function level. Supports
  recursion; improves readability by separating main logic from helpers.
- `let` (in `do` blocks): Use for locally scoped, non-recursive bindings that
  belong tightly to a specific `do` step.

### Laziness Awareness

- Leverage Haskell's default lazy evaluation correctly.
- Introduce explicit strictness (`!`, `seq`, `BangPatterns`) only when
  profiling confirms a space leak or performance issue.
- When inspecting variables in GHCi, unevaluated thunks appear as `_thunk`
  from `:print`; use `:force` to evaluate them (with caution for infinite
  structures).

### Immutability

- Default to immutable data structures. Introduce mutability (e.g., `IORef`,
  `MVar`) only when there is a clear, justified need.

### Documentation

- All public (exported) functions MUST have a Haddock comment starting with
  `-- |` describing the purpose, parameters, and return value.
- Internal helper functions should have brief inline comments where the
  intent is not immediately obvious.

---

## 3. The RDD Loop (Strict Verification Workflow)

When instructed to write or refactor code, follow this loop without deviation:

1. **Understand Context**
   Use `[EDITOR_READ_TOOL]` (`pms-local-mcp-server:pms-read-file`) or
   `[EDITOR_GREP_TOOL]` (`pms-local-mcp-server:pms-grep-file`) to read the
   target module and understand its types, imports, and structure.

2. **Modify Code**
   Use `[EDITOR_EDIT_TOOL]` (`pms-local-mcp-server:pms-replace-file`) to
   write the new logic or apply the refactoring, per the usage notes in
   `adapters/adapter_editor_zed.md`.

3. **Immediate Validation (CRITICAL)**
   - Switch to the active GHCi session via `pty-mcp-server`.
   - Execute `:reload` (`[CMD_RELOAD]`) to reload the modified files.
   - Poll output with `agent-proc-read` until the GHCi prompt returns.

4. **Interpret Results**
   - On **success** (`Ok, N module(s) loaded.`): proceed to step 5.
   - On **error**: do NOT report completion. Go to the self-correction step.

5. **Self-Correction (Error Auto-Fix Loop)**
   1. Detect the error location using `[GHC_ERROR_PATTERN]`:
      match `^(.+):(\d+):(\d+): error:` in the output.
   2. Jump to the error location using `[EDITOR_JUMP_CMD]`
      (`zed <FilePath>:<Line>` via `agent-proc-write`).
   3. Read surrounding context with `[EDITOR_READ_TOOL]`.
   4. Analyze the error message and determine the fix.
   5. Apply the fix with `[EDITOR_EDIT_TOOL]`.
   6. Execute `:reload` again. Return to step 4.

6. **Completion Gate (Haskell-Specific)**
   Only report task completion when ALL of the following are satisfied:
   - GHC confirms: `Ok, N module(s) loaded.` (zero compile errors).
   - `cabal build` (`[BUILD_CMD]`) completes with zero errors.
   - `cabal test --test-show-details=direct --test-option=-v`
     (`[TEST_VERBOSE_CMD]`) is run and all `hspec` (`[TEST_FRAMEWORK]`)
     tests pass.
   - No remaining `-Wall` warnings, or each remaining warning is explicitly
     justified to the user.

---

## 4. Dependency Management

If a "Could not load module" or "unknown package" error appears:

1. Read the `.cabal` file with `[EDITOR_READ_TOOL]`.
2. Add the missing package name under the appropriate `build-depends:`
   stanza using `[EDITOR_EDIT_TOOL]`.
3. Run `cabal update` (`[UPDATE_CMD]`) then `cabal build` (`[BUILD_CMD]`).
4. After a successful build, restart GHCi with `[START_REPL]` (`cabal repl`)
   to reload the environment with the new package available.

---

## 5. Error Pattern Reference

| Placeholder             | Value (from `adapter_lang_haskell.md`) |
|--------------------------|-----------------------------------------|
| `[GHC_ERROR_PATTERN]`    | Regex: `^(.+):(\d+):(\d+): error:`     |
| `[GHC_WARNING_PATTERN]`  | Regex: `^(.+):(\d+):(\d+): warning:`   |

Match groups (both patterns):
- Group 1: `<FilePath>`
- Group 2: `<Line>`
- Group 3: `<Column>`

Use `[EDITOR_JUMP_CMD]` (`zed <FilePath>:<Line>`) to navigate to the error
location after matching.

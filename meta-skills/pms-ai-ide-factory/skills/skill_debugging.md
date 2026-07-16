# Skill: Language-Agnostic Interactive Debugging & UI Synchronization

## 1. Purpose

This skill dictates how you trace logic, find runtime bugs, and synchronize
the developer's editor UI with the interactive debugging session.

---

## 2. STRICT RULE: Editor UI Synchronization (CRITICAL)

Whenever the debugger halts, the developer MUST see exactly where it halted.

- Monitor all REPL output from `agent-proc-read` for `[BREAKPOINT_PATTERN]`
  (defined in the active language adapter).
- When `[BREAKPOINT_PATTERN]` matches:
  1. Extract `<FilePath>` and `<Line>` from the match groups.
  2. IMMEDIATELY execute `:! [EDITOR_OPEN_CMD] <FilePath>:<Line>` via
     `agent-proc-write` to sync the editor UI — the `:!` prefix runs a
     shell command from within the REPL without leaving the debug session.
     (For REPLs that do not support `:!`, use a separate shell process.)
  3. Do NOT proceed with further analysis until the UI is synchronized.

---

## 3. Breakpoint Setup Workflow

1. Use `[CMD_LOAD]` (not just `[CMD_RELOAD]`) to ensure the target module is
   fully loaded in the debugging context.

   > **REPL Interpreter Mode (IMPORTANT)**: Some REPLs launched via a build
   > tool (e.g. `cabal repl`) default to loading pre-compiled object code,
   > which disables breakpoints (`Module is not interpreted`). To force
   > interpreter mode:
   > 1. Launch with optimization disabled: e.g. `cabal repl --ghc-options="-O0"`
   > 2. After the REPL prompt appears, reload the target module with the `*`
   >    prefix to force interpreted loading:
   >    `[CMD_LOAD] *<ModuleName>`  (e.g. `:load *Calculator`)
   > 3. Confirm the output shows `(interpreted)` before setting breakpoints.

2. Set a breakpoint using `[CMD_BREAK_FUNC] <FuncName>` or
   `[CMD_BREAK_LINE] <File> <Line>`.
3. Confirm the breakpoint with `[CMD_SHOW_BREAKS]`.
4. Call the target function or expression in the REPL to trigger execution.

---

## 4. Debugging Loop

1. **Initiate**: Start debugging with `[CMD_DEBUG_START]` via `agent-proc-write`.
2. **Advance**: Send `[CMD_STEP]`, `[CMD_STEP_LOCAL]`, or `[CMD_CONTINUE]` via
   `agent-proc-write`.
3. **Detect Halt**: Poll with `agent-proc-read`. Match output against
   `[BREAKPOINT_PATTERN]`.
4. **Synchronize UI**: Execute `[EDITOR_OPEN_CMD]` as described in section 2.
5. **Inspect State**:
   - Use `[CMD_SHOW_BINDINGS]` to list all local variables at the current stop.
   - Use `[CMD_PRINT_VAR] <var>` to inspect a variable without forcing thunks.
   - Use `[CMD_FORCE_EVAL] <var>` to force-evaluate a thunk and see its value.
   - See section 5 for the `:print` vs `:force` decision guide.
6. **Trace History** (optional): Use `[CMD_TRACE]` to execute with tracing,
   then `[CMD_HISTORY]` to review, `[CMD_BACK]` / `[CMD_FORWARD]` to navigate.
7. **Iterate**: Repeat steps 2–6 to trace the bug's root cause.
8. **Resolve**: Apply a fix with `[EDITOR_EDIT_TOOL]`, then reload with
   `[CMD_RELOAD]` to confirm the fix.
9. **Cleanup**: After the session, delete breakpoints with `[CMD_DELETE_ALL]`
   and exit with `[CMD_ABANDON]`.

---

## 5. :print vs :force Decision Guide

```
[CMD_PRINT_VAR] <var>
  -> Displays without evaluating thunks.
  -> Safe for infinite/large data structures.
  -> Returns "_thunk" if the value has not been evaluated yet.

[CMD_FORCE_EVAL] <var>
  -> Forces thunk evaluation before displaying.
  -> Use when :print returns "_thunk" and you need the actual value.
  -> WARNING: Do NOT use on potentially infinite data structures.

Recommended procedure:
  1. Try [CMD_PRINT_VAR] first (no side effects).
  2. If "_thunk" is returned and a concrete value is needed, use [CMD_FORCE_EVAL].
  3. If infinite data is suspected, use [CMD_TRACE] + [CMD_HISTORY] instead.
```

---

## 6. Breakpoint Management Reference

| Action                  | Command                  |
|-------------------------|--------------------------|
| Set breakpoint (func)   | `[CMD_BREAK_FUNC]`       |
| Set breakpoint (line)   | `[CMD_BREAK_LINE]`       |
| List breakpoints        | `[CMD_SHOW_BREAKS]`      |
| Delete one breakpoint   | `[CMD_DELETE_BREAK] <N>` |
| Delete all breakpoints  | `[CMD_DELETE_ALL]`       |
| Abandon debug session   | `[CMD_ABANDON]`          |

---

## 7. Exception Debugging

To break on exceptions or runtime errors (where the language/REPL supports it):

- `[CMD_BREAK_ON_EXCEPTION]`: Break on any thrown exception.
- `[CMD_BREAK_ON_ERROR]`: Break on errors specifically.

After enabling these, run the target expression to trigger the break, then
follow the standard debugging loop (section 4) from step 3.

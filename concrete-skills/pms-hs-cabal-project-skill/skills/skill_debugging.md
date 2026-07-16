# Skill: GHCi Interactive Debugging

## 1. Purpose

This skill dictates how to trace Haskell logic and find runtime bugs using
GHCi (launched through `cabal repl`).

This is an **AI-internal working phase**. The human is not involved.
cabal repl is launched only when needed — type checking, breakpoint tracing,
or runtime error investigation. If the issue can be resolved by reading the
code, REPL is not required.

---

## 2. Breakpoint Halt Detection

When GHCi halts at a breakpoint, AI confirms the halted position for its own
analysis. This is an internal step — not a presentation to the human.

- Monitor all GHCi output from `agent-proc-read` for the breakpoint pattern
  `Stopped in ` (`[BREAKPOINT_PATTERN]`, defined in
  `adapters/adapter_lang_haskell.md`).
- When the pattern matches:
  1. Extract `<FilePath>` and `<Line>` from the matched output.
  2. Execute `:! zed <FilePath>:<Line>` (`[EDITOR_OPEN_CMD]`) via
     `agent-proc-write` to confirm the position in context.
     (The `:!` prefix runs a shell command from within GHCi without
     leaving the debug session.)
  3. Continue analysis from the confirmed position.

---

## 3. Breakpoint Setup Workflow

1. Launch `cabal repl` with optimization disabled to allow interpreter mode:
   ```
   cabal repl --ghc-options="-O0"
   ```
2. After the `ghci> ` prompt appears, force the target module to load in
   interpreted mode using the `*` prefix with `:load` (`[CMD_LOAD]`):
   ```
   :load *<ModuleName>   -- e.g. :load *Calculator
   ```
   Confirm the output shows `( src\<File>.hs, interpreted )` before proceeding.
   Without this step, `:break` will fail with `Module is not interpreted`.
3. Set a breakpoint using `:break <FuncName>` (`[CMD_BREAK_FUNC]`) or
   `:break <File> <Line>` (`[CMD_BREAK_LINE]`).
4. Confirm the breakpoint with `:show breaks` (`[CMD_SHOW_BREAKS]`).
5. Call the target function or expression in GHCi to trigger execution.

---

## 4. Debugging Loop

1. **Initiate**: Set a breakpoint with `:break <FuncName>` (`[CMD_DEBUG_START]`)
   and call the target expression via `agent-proc-write`.
2. **Advance**: Send `:step` (`[CMD_STEP]`), `:steplocal` (`[CMD_STEP_LOCAL]`),
   or `:continue` (`[CMD_CONTINUE]`) via `agent-proc-write`.
3. **Detect Halt**: Poll with `agent-proc-read`. Match output against
   `Stopped in ` (`[BREAKPOINT_PATTERN]`).
4. **Confirm Position**: Execute `zed <FilePath>:<Line>` as described in
   section 2 to confirm where execution halted.
5. **Inspect State**:
   - Use `:show bindings` (`[CMD_SHOW_BINDINGS]`) to list all local variables
     at the current stop.
   - Use `:print <var>` (`[CMD_PRINT_VAR]`) to inspect a variable without
     forcing thunks.
   - Use `:force <var>` (`[CMD_FORCE_EVAL]`) to force-evaluate a thunk and
     see its value.
   - See section 5 for the `:print` vs `:force` decision guide.
6. **Trace History** (optional): Use `:trace <expr>` (`[CMD_TRACE]`) to
   execute with tracing, then `:history` (`[CMD_HISTORY]`) to review,
   `:back` (`[CMD_BACK]`) / `:forward` (`[CMD_FORWARD]`) to navigate.
7. **Iterate**: Repeat steps 2–6 to trace the bug's root cause.
8. **Resolve**: Apply a fix with `[EDITOR_EDIT_TOOL]`, then reload with
   `:reload` (`[CMD_RELOAD]`) to confirm the fix.
9. **Cleanup**: After the session, delete breakpoints with `:delete *`
   (`[CMD_DELETE_ALL]`) and exit with `:abandon` (`[CMD_ABANDON]`).

---

## 5. :print vs :force Decision Guide

```
:print <var>  ([CMD_PRINT_VAR])
  -> Displays without evaluating thunks.
  -> Safe for infinite/large data structures.
  -> Returns "_thunk" if the value has not been evaluated yet.

:force <var>  ([CMD_FORCE_EVAL])
  -> Forces thunk evaluation before displaying.
  -> Use when :print returns "_thunk" and you need the actual value.
  -> WARNING: Do NOT use on potentially infinite data structures.

Recommended procedure:
  1. Try :print first (no side effects).
  2. If "_thunk" is returned and a concrete value is needed, use :force.
  3. If infinite data is suspected, use :trace + :history instead.
```

---

## 6. Breakpoint Management Reference

| Action                  | GHCi Command           | Placeholder           |
|--------------------------|------------------------|-------------------------|
| Set breakpoint (func)    | `:break <FuncName>`    | `[CMD_BREAK_FUNC]`    |
| Set breakpoint (line)    | `:break <File> <Line>` | `[CMD_BREAK_LINE]`    |
| List breakpoints         | `:show breaks`         | `[CMD_SHOW_BREAKS]`   |
| Delete one breakpoint    | `:delete <N>`          | `[CMD_DELETE_BREAK]`  |
| Delete all breakpoints   | `:delete *`            | `[CMD_DELETE_ALL]`    |
| Abandon debug session    | `:abandon`             | `[CMD_ABANDON]`       |

---

## 7. Exception Debugging

To break on exceptions or runtime errors:

- `:set -fbreak-on-exception` (`[CMD_BREAK_ON_EXCEPTION]`): Break on any
  thrown exception.
- `:set -fbreak-on-error` (`[CMD_BREAK_ON_ERROR]`): Break on errors
  specifically.

After enabling these, run the target expression to trigger the break, then
follow the standard debugging loop (section 4) from step 3.

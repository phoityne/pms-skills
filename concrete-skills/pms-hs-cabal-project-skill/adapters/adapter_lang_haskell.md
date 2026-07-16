# Language Adapter: Haskell (GHCi)

This adapter defines all GHCi REPL commands used by the agent.
All placeholders below are consumed by skill_repl_dev.md, skill_debugging.md,
and skill_coding.md.

---

## Inspection Commands

| Placeholder             | Value             | Description                                      |
|-------------------------|-------------------|--------------------------------------------------|
| `[CMD_RELOAD]`          | `:reload`         | Reload all currently loaded source files         |
| `[CMD_TYPE_INSPECT]`    | `:type`           | Print the type of an expression                  |
| `[CMD_INFO_INSPECT]`    | `:info`           | Print info about a name (class, instances, etc.) |
| `[CMD_DOC_INSPECT]`     | `:doc`            | Display Haddock documentation for a name         |
| `[CMD_BROWSE]`          | `:browse`         | List exported names from a module                |
| `[CMD_KIND_INSPECT]`    | `:kind`           | Print the kind of a type constructor             |

---

## Multiline Evaluation Commands

| Placeholder                  | Value   | Description                        |
|------------------------------|---------|------------------------------------|
| `[CMD_EVAL_MULTILINE_START]` | `:{ `   | Begin a multiline input block      |
| `[CMD_EVAL_MULTILINE_END]`   | `:}`    | End a multiline input block        |

---

## Session Management Commands

| Placeholder           | Value              | Description                                       |
|-----------------------|--------------------|---------------------------------------------------|
| `[CMD_LOAD]`          | `:load`            | Load a specific source file into the REPL         |
| `[CMD_MODULE_ADD]`    | `:module +`        | Temporarily add a module import to the session    |
| `[CMD_SET_EXT]`       | `:set -X`          | Enable a language extension in the REPL session   |
| `[CMD_SHOW_LANGUAGE]` | `:set`             | Show currently active flags and extensions        |
| `[CMD_SHOW_IMPORTS]`  | `:show imports`    | Show currently active imports                     |

---

## Debugging Commands

| Placeholder             | Value           | Description                                        |
|-------------------------|-----------------|----------------------------------------------------|
| `[CMD_DEBUG_START]`     | `:break`        | Set a breakpoint and initiate a debugging session  |
| `[CMD_STEP]`            | `:step`         | Step to the next evaluation                        |
| `[CMD_CONTINUE]`        | `:continue`     | Continue execution until the next breakpoint       |
| `[CMD_PRINT_VAR]`       | `:print`        | Print a variable without forcing thunks            |
| `[CMD_FORCE_EVAL]`      | `:force`        | Force-evaluate a variable (evaluates thunks)       |
| `[CMD_BREAK_FUNC]`      | `:break`        | Set a breakpoint at a named function               |
| `[CMD_BREAK_LINE]`      | `:break`        | Set a breakpoint at a specific file/line           |
| `[CMD_SHOW_BREAKS]`     | `:show breaks`  | List all active breakpoints                        |
| `[CMD_DELETE_BREAK]`    | `:delete`       | Delete a specific breakpoint by number             |
| `[CMD_DELETE_ALL]`      | `:delete *`     | Delete all breakpoints                             |
| `[CMD_ABANDON]`         | `:abandon`      | Abandon the current debugging session              |
| `[CMD_TRACE]`           | `:trace`        | Execute an expression with tracing enabled         |
| `[CMD_HISTORY]`         | `:history`      | Show recent execution history                      |
| `[CMD_BACK]`            | `:back`         | Move back one step in history                      |
| `[CMD_FORWARD]`         | `:forward`      | Move forward one step in history                   |
| `[CMD_STEP_LOCAL]`      | `:steplocal`    | Step to the next evaluation in the same function   |
| `[CMD_STEP_MODULE]`     | `:stepmodule`   | Step to the next evaluation in the same module     |
| `[CMD_SHOW_BINDINGS]`   | `:show bindings`| Show all local variable bindings at current stop   |

---

## Exception/Error Break Commands

| Placeholder                | Value                              | Description                     |
|----------------------------|------------------------------------|----------------------------------|
| `[CMD_BREAK_ON_EXCEPTION]` | `:set -fbreak-on-exception`        | Break on any exception           |
| `[CMD_BREAK_ON_ERROR]`     | `:set -fbreak-on-error`            | Break on error                   |

---

## Error Pattern Recognition

| Placeholder            | Value                          | Description                                       |
|------------------------|--------------------------------|---------------------------------------------------|
| `[BREAKPOINT_PATTERN]` | `Stopped in `                  | Regex to detect a GHCi debugger halt in output    |
| `[GHC_ERROR_PATTERN]`  | `^(.+):(\d+):(\d+): error:`   | Regex to detect a GHC compiler error line         |
| `[GHC_WARNING_PATTERN]`| `^(.+):(\d+):(\d+): warning:` | Regex to detect a GHC compiler warning line       |

---

## REPL Prompt

| Item              | Value     |
|-------------------|-----------|
| REPL prompt       | `ghci> `  |
| Continuation prompt | `ghci| ` |

Use the presence of `ghci> ` as the polling completion marker in
`agent-proc-read` loops.

# Language Adapter Template: lang_<language>.md

This template defines the contract that every language adapter must fulfill.
Copy this file, rename it to `lang_<your_language>.md`, and fill in the
`= <value>` columns with the actual commands for the target language/REPL.

---

## Inspection Commands

| Placeholder             | Must Implement | Description                                      |
|-------------------------|----------------|--------------------------------------------------|
| `[CMD_RELOAD]`          | Yes            | Reload all currently loaded source files         |
| `[CMD_TYPE_INSPECT]`    | Yes            | Print the type of an expression                  |
| `[CMD_INFO_INSPECT]`    | Yes            | Print info about a name (class, function, etc.)  |
| `[CMD_DOC_INSPECT]`     | Recommended    | Display documentation for a name                 |
| `[CMD_BROWSE]`          | Recommended    | List exported names from a module                |
| `[CMD_KIND_INSPECT]`    | Optional       | Print the kind of a type constructor             |

## Multiline Evaluation Commands

| Placeholder                  | Must Implement | Description                            |
|------------------------------|----------------|----------------------------------------|
| `[CMD_EVAL_MULTILINE_START]` | Recommended    | Begin a multiline input block          |
| `[CMD_EVAL_MULTILINE_END]`   | Recommended    | End a multiline input block            |

## Session Management Commands

| Placeholder           | Must Implement | Description                                       |
|-----------------------|----------------|---------------------------------------------------|
| `[CMD_LOAD]`          | Recommended    | Load a specific source file into the REPL         |
| `[CMD_MODULE_ADD]`    | Optional       | Temporarily add a module import to the session    |
| `[CMD_SET_EXT]`       | Optional       | Enable a language extension in the REPL session   |
| `[CMD_SHOW_LANGUAGE]` | Optional       | Show currently active language extensions         |
| `[CMD_SHOW_IMPORTS]`  | Optional       | Show currently active imports                     |

## Debugging Commands

| Placeholder             | Must Implement | Description                                      |
|-------------------------|----------------|--------------------------------------------------|
| `[CMD_DEBUG_START]`     | Recommended    | Initiate a debugging session                     |
| `[CMD_STEP]`            | Recommended    | Step to the next evaluation                      |
| `[CMD_CONTINUE]`        | Recommended    | Continue execution until the next breakpoint     |
| `[CMD_PRINT_VAR]`       | Recommended    | Print a variable (without forcing thunks)        |
| `[CMD_FORCE_EVAL]`      | Recommended    | Force-evaluate a variable (evaluates thunks)     |
| `[CMD_BREAK_FUNC]`      | Optional       | Set a breakpoint at a named function             |
| `[CMD_BREAK_LINE]`      | Optional       | Set a breakpoint at a specific file/line         |
| `[CMD_SHOW_BREAKS]`     | Optional       | List all active breakpoints                      |
| `[CMD_DELETE_BREAK]`    | Optional       | Delete a specific breakpoint by number           |
| `[CMD_DELETE_ALL]`      | Optional       | Delete all breakpoints                           |
| `[CMD_ABANDON]`         | Optional       | Abandon the current debugging session            |
| `[CMD_TRACE]`           | Optional       | Execute an expression with tracing enabled       |
| `[CMD_HISTORY]`         | Optional       | Show recent execution history                    |
| `[CMD_BACK]`            | Optional       | Move back one step in history                    |
| `[CMD_FORWARD]`         | Optional       | Move forward one step in history                 |
| `[CMD_STEP_LOCAL]`      | Optional       | Step to the next evaluation in the same function |
| `[CMD_STEP_MODULE]`     | Optional       | Step to the next evaluation in the same module   |
| `[CMD_SHOW_BINDINGS]`   | Optional       | Show all local variable bindings at current stop |

## Exception/Error Break Commands

| Placeholder                | Must Implement | Description                                  |
|----------------------------|----------------|----------------------------------------------|
| `[CMD_BREAK_ON_EXCEPTION]` | Optional       | Break on any exception                       |
| `[CMD_BREAK_ON_ERROR]`     | Optional       | Break on error (a subset of exceptions)      |

## Error Pattern Recognition

| Placeholder            | Must Implement | Description                                          |
|------------------------|----------------|------------------------------------------------------|
| `[BREAKPOINT_PATTERN]` | Recommended    | Regex to detect a debugger halt in REPL output       |
| `[GHC_ERROR_PATTERN]`  | Optional       | Regex to detect a compiler error line in output      |
| `[GHC_WARNING_PATTERN]`| Optional       | Regex to detect a compiler warning line in output    |

> **Usage note**: `[BREAKPOINT_PATTERN]` is consumed by `skills/skill_debugging.md`.
> `[GHC_ERROR_PATTERN]` and `[GHC_WARNING_PATTERN]` are consumed by
> `skills/skill_coding.md` for the error-jump workflow.

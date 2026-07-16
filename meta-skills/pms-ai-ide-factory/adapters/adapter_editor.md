# Editor Adapter Template: editor_<editor>.md

This template defines the contract that every editor adapter must fulfill.
Copy this file, rename it to `editor_<your_editor>.md`, and fill in the
`= <value>` columns with the actual commands/tool names for the target editor.

---

## File Navigation Commands

| Placeholder          | Must Implement | Description                                               |
|----------------------|----------------|-----------------------------------------------------------|
| `[EDITOR_OPEN_CMD]`  | Yes            | Open a file at a specific line (used for UI sync after    |
|                      |                | debugger breakpoint halt): `<cmd> <FilePath>:<Line>`      |
| `[EDITOR_JUMP_CMD]`  | Recommended    | Jump to a file/line from a compiler error (same form as   |
|                      |                | EDITOR_OPEN_CMD but semantically distinct — error jump)   |

## File I/O Tools

| Placeholder           | Must Implement | Description                                          |
|-----------------------|----------------|------------------------------------------------------|
| `[EDITOR_READ_TOOL]`  | Yes            | Tool name or command to read a file's content        |
| `[EDITOR_EDIT_TOOL]`  | Yes            | Tool name or command to apply edits to a file        |

## Search & Diagnostics Tools

| Placeholder           | Must Implement | Description                                          |
|-----------------------|----------------|------------------------------------------------------|
| `[EDITOR_GREP_TOOL]`  | Recommended    | Tool name or command for text search across files    |
| `[EDITOR_DIAG_TOOL]`  | Recommended    | Tool name or command to retrieve editor diagnostics  |

## Peer Review UI Commands

These commands are used **only during peer review** to assist human understanding.
They are supplementary aids — not substitutes for AI explanation in text.
Do NOT use during AI-internal coding or debugging phases.

| Placeholder                    | Must Implement | Description                                                  |
|-------------------------------|----------------|--------------------------------------------------------------|
| `[EDITOR_TOGGLE_TREE_CMD]`    | Optional       | Toggle the file tree panel (used to orient the reviewer to   |
|                                |                | the overall package structure during explanation)            |
| `[EDITOR_TOGGLE_OUTLINE_CMD]` | Optional       | Toggle the symbol outline panel (used to show function list  |
|                                |                | of the module under review)                                  |

---

## edit_file Usage Notes

Provide adapter-specific notes on how `[EDITOR_EDIT_TOOL]` must be called.
For example:

- Whether it uses a diff/patch format or full file replacement.
- How to specify multiple edits in a single call.
- Any gotchas for the target editor's built-in tool.

---

## Extensibility

To support a new editor, create a new file `editor_<name>.md` following this
template and update the Initialization Phase in `SKILL.md` to detect and load
it.

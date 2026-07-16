# Editor Adapter: Zed (via pms-local-mcp-server)

This adapter defines file I/O and navigation commands for the Zed editor,
using pms-local-mcp-server MCP tools as the agent's interface.

---

## File Navigation Commands

| Placeholder          | Value                    | Description                                              |
|----------------------|--------------------------|----------------------------------------------------------|
| `[EDITOR_OPEN_CMD]`  | `zed <FilePath>:<Line>`  | Open a file at a specific line in Zed (UI sync after     |
|                      |                          | debugger breakpoint halt). Execute via `agent-proc-write`|
|                      |                          | in an active shell session.                              |
| `[EDITOR_JUMP_CMD]`  | `zed <FilePath>:<Line>`  | Jump to a compiler error location in Zed.                |

---

## File I/O Tools

| Placeholder           | Value                                    | Description                         |
|-----------------------|------------------------------------------|-------------------------------------|
| `[EDITOR_READ_TOOL]`  | `pms-local-mcp-server:pms-read-file`     | Read a file's content               |
| `[EDITOR_EDIT_TOOL]`  | `pms-local-mcp-server:pms-replace-file`  | Apply edits to a file               |

---

## Search & Diagnostics Tools

| Placeholder           | Value                                    | Description                              |
|-----------------------|------------------------------------------|------------------------------------------|
| `[EDITOR_GREP_TOOL]`  | `pms-local-mcp-server:pms-grep-file`     | Text search across files                 |
| `[EDITOR_DIAG_TOOL]`  | n/a — use GHCi output and `cabal build`  | No dedicated diagnostics tool; rely on   |
|                       |                                          | compiler output via pty-mcp-server.      |

---

## pms-replace-file Usage Notes

`pms-local-mcp-server:pms-replace-file` performs **literal text replacement**.

- Parameters: `path` (string) and `replacements` (array of `{oldText, newText}` objects).
- Each replacement rule substitutes **all occurrences** of `oldText` with `newText`.
- Rules are applied **in order**; later rules see the result of earlier rules.
- `oldText` must match the file content **exactly** (including whitespace and
  line endings). Copy from a prior `pms-read-file` call to avoid mismatches.
- To insert new content, include enough surrounding context in `oldText` to make
  it unique within the file.
- To delete content, set `newText` to an empty string `""`.
- Multiple independent edits can be batched in a single call by providing
  multiple entries in the `replacements` array.

---

## Peer Review UI Panel Commands

These commands are used **only during peer review** (`skill_peer_review.md`)
to assist human understanding. Do NOT use during AI-internal coding or debugging.

Always announce the UI action in text **before** executing the command.

| Placeholder                    | Value                                                                                                                          | Description                                    |
|-------------------------------|--------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------|
| `[EDITOR_TOGGLE_TREE_CMD]`    | `zed <ProjectRoot>` | Open project root in Zed — file tree appears automatically in left dock. (Ctrl+B is remapped to AI chat panel in current Zed; CLI open is the reliable alternative. Confirmed: 2026-06-28) |
| `[EDITOR_TOGGLE_OUTLINE_CMD]` | *(text-only guidance — see Notes)* | Instruct the human to press `Ctrl+Shift+O` manually to open the symbol list palette. PowerShell SendKeys cannot hold the palette open (it closes immediately when Zed loses focus). Confirmed broken: 2026-06-28. |

**Notes:**
- `[EDITOR_TOGGLE_TREE_CMD]`: Use `zed <ProjectRoot>` via shell. The file tree
  appears in the left dock automatically when a folder is opened. Do NOT use
  Ctrl+B — in current Zed (Windows) this opens the AI chat panel, not the file
  tree.
- `[EDITOR_TOGGLE_OUTLINE_CMD]`: `Ctrl+Shift+O` triggers `outline::Toggle`, a
  floating symbol palette. It closes the moment Zed loses focus, so PowerShell
  SendKeys cannot keep it open reliably. Instead, announce in text:
  "Please press Ctrl+Shift+O to open the symbol list" and explain the symbols
  verbally. The `outline_panel::Toggle` action (Outline Panel as a persistent
  sidebar) is an alternative but has no default keybinding — user must set it
  manually in keymap.json if desired.
- Execute shell commands via `agent-proc-run` / `agent-proc-write`.
- macOS equivalent: use `osascript` (out of scope for this adapter).

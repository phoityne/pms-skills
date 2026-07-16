# Skill: REPL-Driven API Discovery & Snippet Testing

## 1. Purpose

This skill defines the workflow for exploring language APIs, discovering types,
and testing logic snippets interactively — without hallucinating facts.

---

## 2. Core Principles (STRICTLY ENFORCED)

- **Zero Guessing**: NEVER guess type signatures, behaviors, or module exports.
  Always query the REPL first.
- **Single Source of Truth**: The output from `agent-proc-read` after sending a
  REPL command is the absolute truth. If your internal knowledge contradicts the
  REPL output, the REPL output is always correct.
- **Verify Before Answering**: If the developer asks "How does X work?" or
  "What is the type of Y?", query the REPL before generating a response.

---

## 3. REPL Session Management

### Starting the REPL

1. Execute `[START_REPL]` (or `[START_REPL_TARGET]` for a specific component)
   via `agent-proc-write`.
2. Call `agent-proc-read` repeatedly until the REPL prompt appears in the
   output (e.g., a `>` style prompt, or a version/startup message).
3. Once the prompt is detected, the REPL is ready for commands.

### Polling Pattern (Reading REPL Output)

1. Send a command via `agent-proc-write`.
2. Call `agent-proc-read` to retrieve output.
3. If the response is empty or incomplete, the REPL is still processing —
   wait briefly and call `agent-proc-read` again.
4. Stop polling when the REPL prompt reappears in the output.
5. For long-running operations (builds, loading large modules), repeat reads
   until the prompt returns; collect all chunks.

**Liveness Probe (process silent for several consecutive reads):**

If `agent-proc-read` returns empty output repeatedly, the process may be
waiting for input rather than processing. Before assuming a hang:

1. Send a newline (`"\n"`) via `agent-proc-write` and call `agent-proc-read`.
   - If output resumes, the process was waiting for input — respond
     appropriately (e.g., answer an interactive prompt).
   - If still empty, try sending a space (`" "`) followed by a newline.
2. Repeat the liveness probe up to 3 times at 2-second intervals.
3. If the process remains silent after all probes, treat as a hang and
   follow the REPL Recovery procedure below.

**Timeout limits:**

| Operation                  | Max wait  | Notes                              |
|----------------------------|-----------|------------------------------------|
| REPL startup / reload      | ~60 sec   | 60 polls at 1-second intervals     |
| First build / linking      | ~5 min    | 300 polls at 1-second intervals    |

When the limit is reached and liveness probes are exhausted, proceed to
REPL Recovery.

### REPL Recovery (Hang or Unresponsive)

1. Send `\x03` (Ctrl+C equivalent) via `agent-proc-write` to interrupt.
2. If the REPL is still unresponsive, terminate the session and restart with
   `[START_REPL]`.
3. After restart, use `[CMD_LOAD]` to reload the target file(s).

### :load vs :reload

- `[CMD_LOAD] <File>`: Load a new file into the session (first time, or adding
  a new file). Clears previously loaded modules.
- `[REPL_RELOAD_CMD]` / `[CMD_RELOAD]`: Reload all currently loaded files
  after editing. Use this in the RDD loop after every `edit_file` call.

### Language Extensions & Temporary Imports

- `[CMD_SET_EXT]`: Enable a language extension for the current session
  (e.g., `:set -XOverloadedStrings`).
- `[CMD_MODULE_ADD]`: Add a module import temporarily
  (e.g., `:module + Data.List`).

### Session Reset Conditions

Restart the REPL session (`[START_REPL]`) when:

- Type errors or import errors persist after repeated `[CMD_RELOAD]` calls.
- The REPL's internal state appears inconsistent.

---

## 4. API & Type Query Workflow

When the developer asks about an API, type, or module:

1. **Send Query**: Use `agent-proc-write` to send the appropriate inspection
   command:
   - `[CMD_TYPE_INSPECT] <expr>` — type of an expression
   - `[CMD_INFO_INSPECT] <name>` — info about a name (instances, constructors)
   - `[CMD_DOC_INSPECT] <name>` — documentation for a name
   - `[CMD_BROWSE] <Module>` — list all exports of a module
   - `[CMD_KIND_INSPECT] <Type>` — kind of a type constructor
2. **Poll Output**: Use `agent-proc-read` (repeat if needed) to capture the
   compiler's response.
3. **Analyze & Respond**: Base your response on the concrete REPL output.
   Cite the type signature or documentation returned.

---

## 5. Snippet Testing Workflow

When testing a logic expression before implementing it in the main codebase:

1. Send the snippet to the REPL via `agent-proc-write`.
   - Single line: send as-is.
   - Multiline block: wrap with `[CMD_EVAL_MULTILINE_START]` /
     `[CMD_EVAL_MULTILINE_END]`.
2. Poll output with `agent-proc-read`.
3. If it succeeds, proceed to implement it in source files using
   `[EDITOR_EDIT_TOOL]`.
4. If it fails, analyze the error, adjust the snippet, and retry in the REPL.

---

## 6. Quick Reference: Inspection Commands

> Concrete values are defined in the active language adapter.

| Placeholder              | Typical Purpose                                |
|--------------------------|------------------------------------------------|
| `[CMD_TYPE_INSPECT]`     | Type of an expression                          |
| `[CMD_INFO_INSPECT]`     | Info about a name (class, instances, etc.)     |
| `[CMD_DOC_INSPECT]`      | Haddock / docstring for a name                 |
| `[CMD_BROWSE]`           | All exports of a module                        |
| `[CMD_KIND_INSPECT]`     | Kind of a type constructor                     |
| `[CMD_EVAL_MULTILINE_START]` | Begin a multiline input block             |
| `[CMD_EVAL_MULTILINE_END]`   | End a multiline input block               |

---

## 7. Completion

After completing an API query or snippet test, report your findings to the
developer based on the REPL output, and wait for the next instruction unless
explicitly told to proceed with implementation.

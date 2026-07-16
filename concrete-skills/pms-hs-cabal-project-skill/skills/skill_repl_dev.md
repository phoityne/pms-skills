# Skill: GHCi-Driven API Discovery & Snippet Testing

## 1. Purpose

This skill defines the workflow for exploring Haskell APIs, discovering types,
and testing logic snippets interactively via GHCi (launched through cabal) —
without hallucinating facts.

---

## 2. Core Principles (STRICTLY ENFORCED)

- **Zero Guessing**: NEVER guess type signatures, behaviors, or module exports.
  Always query GHCi first.
- **Single Source of Truth**: The output from `agent-proc-read` after sending a
  GHCi command is the absolute truth. If your internal knowledge contradicts
  the GHCi output, the GHCi output is always correct.
- **Verify Before Answering**: If the developer asks "How does X work?" or
  "What is the type of Y?", query GHCi before generating a response.

---

## 3. GHCi Session Management

### Starting GHCi

1. Execute `cabal repl` (`[START_REPL]`), or `cabal repl <target>`
   (`[START_REPL_TARGET]`) for a specific component, via `agent-proc-write`
   inside an active shell session.
2. Call `agent-proc-read` repeatedly until the GHCi prompt (`ghci> `) appears
   in the output.
3. Once the prompt is detected, GHCi is ready for commands.

### Polling Pattern (Reading GHCi Output)

1. Send a command via `agent-proc-write`.
2. Call `agent-proc-read` to retrieve output.
3. If the response is empty or incomplete, GHCi is still processing —
   wait briefly and call `agent-proc-read` again.
4. Stop polling when the GHCi prompt (`ghci> `) reappears in the output.
5. For long-running operations (builds, loading large modules), repeat reads
   until the prompt returns; collect all chunks.

**Liveness Probe (process silent for several consecutive reads):**

If `agent-proc-read` returns empty output repeatedly, GHCi (or the underlying
shell) may be waiting for input rather than processing. Before assuming a hang:

1. Send a newline (`"\n"`) via `agent-proc-write` and call `agent-proc-read`.
   - If output resumes, GHCi was waiting for input — respond appropriately.
   - If still empty, try sending a space (`" "`) followed by a newline.
2. Repeat the liveness probe up to 3 times at 2-second intervals.
3. If GHCi remains silent after all probes, treat as a hang and follow
   the GHCi Recovery procedure below.

**Timeout limits:**

| Operation                | Max wait | Notes                            |
|---------------------------|---------|-----------------------------------|
| GHCi startup / `:reload`  | ~60 sec | 60 polls at 1-second intervals    |
| First build / linking     | ~5 min  | 300 polls at 1-second intervals   |

When the limit is reached and liveness probes are exhausted, proceed to
GHCi Recovery.

### GHCi Recovery (Hang or Unresponsive)

1. Send `\x03` (Ctrl+C equivalent) via `agent-proc-write` to interrupt.
2. If GHCi is still unresponsive, call `agent-proc-terminate` and restart
   the shell, then relaunch with `[START_REPL]` (`cabal repl`).
3. After restart, use `:load <File>` (`[CMD_LOAD]`) to reload the target
   file(s).

### :load vs :reload

- `:load <File>` (`[CMD_LOAD]`): Load a new file into the session (first time,
  or adding a new file). Clears previously loaded modules.
- `:reload` (`[REPL_RELOAD_CMD]` / `[CMD_RELOAD]`): Reload all currently
  loaded files after editing. Use this in the RDD loop after every
  `[EDITOR_EDIT_TOOL]` call.

### Language Extensions & Temporary Imports

- `:set -X<Extension>` (`[CMD_SET_EXT]`): Enable a language extension for
  the current session (e.g., `:set -XOverloadedStrings`).
- `:module + <Module>` (`[CMD_MODULE_ADD]`): Add a module import temporarily
  (e.g., `:module + Data.List`).

### Session Reset Conditions

Restart the GHCi session (`[START_REPL]`) when:

- Type errors or import errors persist after repeated `:reload` calls.
- GHCi's internal state appears inconsistent.
- A new dependency was added to the `.cabal` file and `[BUILD_CMD]` has
  completed (see Dependency Management in `skills/skill_coding.md`).

---

## 4. API & Type Query Workflow

When the developer asks about an API, type, or module:

1. **Send Query**: Use `agent-proc-write` to send the appropriate GHCi command:
   - `:type <expr>` (`[CMD_TYPE_INSPECT]`) — type of an expression
   - `:info <name>` (`[CMD_INFO_INSPECT]`) — info about a name (instances, constructors)
   - `:doc <name>` (`[CMD_DOC_INSPECT]`) — Haddock documentation for a name
   - `:browse <Module>` (`[CMD_BROWSE]`) — list all exports of a module
   - `:kind <Type>` (`[CMD_KIND_INSPECT]`) — kind of a type constructor
2. **Poll Output**: Use `agent-proc-read` (repeat if needed) to capture the
   GHCi response.
3. **Analyze & Respond**: Base your response on the concrete GHCi output.
   Cite the type signature or documentation returned.

---

## 5. Snippet Testing Workflow

When testing a logic expression before implementing it in the main codebase:

1. Send the snippet to GHCi via `agent-proc-write`.
   - Single line: send as-is.
   - Multiline block: wrap with `:{ ` (`[CMD_EVAL_MULTILINE_START]`) and
     `:}` (`[CMD_EVAL_MULTILINE_END]`).
2. Poll output with `agent-proc-read`.
3. If it succeeds, proceed to implement it in source files using
   `[EDITOR_EDIT_TOOL]` (`pms-local-mcp-server:pms-replace-file`).
4. If it fails, analyze the error, adjust the snippet, and retry in GHCi.

---

## 6. Quick Reference: GHCi Inspection Commands

| Command              | Placeholder              | Purpose                                    |
|-----------------------|--------------------------|---------------------------------------------|
| `:type <expr>`        | `[CMD_TYPE_INSPECT]`     | Type of an expression                       |
| `:info <name>`        | `[CMD_INFO_INSPECT]`     | Info about a name (class, instances, etc.)  |
| `:doc <name>`         | `[CMD_DOC_INSPECT]`      | Haddock documentation for a name            |
| `:browse <Module>`    | `[CMD_BROWSE]`           | All exports of a module                     |
| `:kind <Type>`        | `[CMD_KIND_INSPECT]`     | Kind of a type constructor                  |
| `:{ `                 | `[CMD_EVAL_MULTILINE_START]` | Begin a multiline input block           |
| `:}`                  | `[CMD_EVAL_MULTILINE_END]`   | End a multiline input block             |
| `:set` (no args)      | `[CMD_SHOW_LANGUAGE]`    | Show currently active flags and extensions  |
| `:show imports`       | `[CMD_SHOW_IMPORTS]`     | Show active imports                         |

---

## 7. Completion

After completing an API query or snippet test, report your findings to the
developer based on the GHCi output, and wait for the next instruction unless
explicitly told to proceed with implementation.

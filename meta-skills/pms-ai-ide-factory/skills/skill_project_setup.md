# Skill: Project Setup (Abstract)

## 1. Purpose

This skill defines the language- and toolchain-agnostic workflow for
initializing a new project from scratch. It uses only abstract placeholders
defined in the active toolchain adapter. Concrete commands (e.g., `cabal init`,
`stack new`) are resolved at runtime by reading the loaded adapter.

---

## 2. Prerequisites

Before starting, confirm the following with the user if not already known:

- **Project name**: the directory name and package name
- **Project root path**: the parent directory where the project folder will be
  created
- **Toolchain**: detected or confirmed in the Initialization Phase
- **Project type**: library, executable, or both (if the toolchain prompts for
  this)

---

## 3. Project Initialization Workflow

### Step 1: Create and move to the project directory

```
[INIT_MKDIR_CMD] <PROJECT_ROOT>/<project-name>
[INIT_CD_CMD] <PROJECT_ROOT>/<project-name>
```

Use `agent-proc-write` to execute these shell commands in the active
`pty-mcp-server` session. Poll `agent-proc-read` to confirm completion.

### Step 2: Initialize the toolchain

Execute `[INIT_CMD]` (defined in the active toolchain adapter) via
`agent-proc-write`. Poll `agent-proc-read` until the command completes.

If `[INIT_CMD]` launches an interactive prompt, respond to each prompt
through `agent-proc-write`. Refer to the toolchain adapter for the expected
prompt sequence and recommended answers.

### Step 3: Verify the generated project structure

Use `[EDITOR_READ_TOOL]` to confirm the following exist:

- The project manifest file (as defined by the toolchain adapter)
- At least one source entry point (`Main` or equivalent)

If verification fails, analyze the output from Step 2 and correct before
proceeding.

### Step 4: First build

Execute `[BUILD_CMD]` via `agent-proc-write`. Poll until complete.
The first build may download and compile dependencies — collect all output
chunks with repeated `agent-proc-read` calls.

On success, report the generated project structure to the user.
On failure, analyze the error output and correct the manifest before retrying.

### Step 5: Launch REPL (optional)

If the user wants to start developing immediately, execute `[START_REPL]`
and confirm the REPL prompt appears before reporting readiness.

---

## 4. Completion Checklist

- [ ] Project directory created at the specified path
- [ ] Toolchain initialized (`[INIT_CMD]` completed without error)
- [ ] Project manifest exists and is well-formed
- [ ] `[BUILD_CMD]` succeeds with zero errors
- [ ] Project structure reported to the user

# Toolchain Adapter Template: toolchain_<tool>.md

This template defines the contract that every toolchain adapter must fulfill.
Copy this file, rename it to `toolchain_<your_tool>.md`, and fill in the
`= <value>` columns with the actual commands for the target build tool.

---

## REPL Commands

| Placeholder              | Must Implement | Description                                             |
|--------------------------|----------------|---------------------------------------------------------|
| `[START_REPL]`           | Yes            | Launch the interactive REPL session                     |
| `[START_REPL_TARGET]`    | Recommended    | Launch REPL for a specific project component/target     |
| `[REPL_RELOAD_CMD]`      | Yes            | Reload source files in the active REPL session          |

## Build Commands

| Placeholder           | Must Implement | Description                                          |
|-----------------------|----------------|------------------------------------------------------|
| `[BUILD_CMD]`         | Yes            | Build the entire project                             |
| `[BUILD_TARGET_CMD]`  | Recommended    | Build a specific package or target                   |
| `[CLEAN_CMD]`         | Recommended    | Clean build artifacts                                |
| `[UPDATE_CMD]`        | Recommended    | Update/fetch package index or dependencies           |

## Test Commands

| Placeholder             | Must Implement | Description                                                                         |
|-------------------------|----------------|-------------------------------------------------------------------------------------|
| `[TEST_CMD]`            | Yes            | Run all test suites                                                                 |
| `[TEST_SUITE_CMD]`      | Recommended    | Run a specific test suite                                                           |
| `[TEST_VERBOSE_CMD]`    | Recommended    | Run tests with verbose output (shows warnings, too)                                 |
| `[TEST_FRAMEWORK]`      | Yes            | Name of the test framework used (e.g., hspec, pytest, cargo test built-in)         |
| `[TEST_FRAMEWORK_DEP]`  | Yes            | Package name to add as a test dependency (e.g., hspec, pytest)                     |

---

## Dependency Management Workflow

Describe the steps to add a new dependency:

1. Edit the project dependency manifest using `[EDITOR_EDIT_TOOL]`.
2. Execute `[UPDATE_CMD]` to refresh the package index.
3. Execute `[BUILD_CMD]` to resolve and build the new dependency.
4. If successful, restart the REPL using `[START_REPL]` to reload the
   environment with the newly available packages.

---

## Project Setup Commands

Define commands used by `skills/skill_project_setup.md` to initialize a new
project from scratch.

| Placeholder          | Must Implement | Description                                                   |
|----------------------|----------------|---------------------------------------------------------------|
| `[INIT_MKDIR_CMD]`   | Yes            | Create the project directory (e.g., `mkdir <dir>`)           |
| `[INIT_CD_CMD]`      | Yes            | Move into the project directory (e.g., `cd <dir>`)           |
| `[INIT_CMD]`         | Yes            | Initialize the toolchain in the current directory             |
| `[INIT_CMD_HERE]`    | Recommended    | Variant of `[INIT_CMD]` that creates a project in-place      |

### Interactive Initialization Notes

If `[INIT_CMD]` launches an interactive prompt, document the expected
prompt sequence and recommended answers here so the agent can respond
via `agent-proc-write` without blocking.

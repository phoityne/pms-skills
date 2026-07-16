# Ecosystem Adapter Template: ecosystem_<manager>.md

This template defines the contract that every ecosystem adapter must fulfill.
Copy this file, rename it to `ecosystem_<your_manager>.md`, and fill in the
`= <value>` columns with the actual commands for the target runtime version
manager.

The ecosystem adapter is responsible for **runtime installation management**
and **environment verification**. It is distinct from the toolchain adapter
(which handles project build commands) and the language adapter (which handles
REPL commands).

---

## Ecosystem Identity

| Placeholder       | Must Implement | Description                                      |
|-------------------|----------------|--------------------------------------------------|
| `[ECO_TOOL_NAME]` | Yes            | Name of the ecosystem manager (e.g., ghcup)     |

---

## Version Management Commands

| Placeholder          | Must Implement | Description                                   |
|----------------------|----------------|-----------------------------------------------|
| `[ECO_VERSION_CMD]`  | Yes            | Show installed runtime versions               |
| `[ECO_LIST_CMD]`     | Recommended    | List all available versions (installed + remote) |
| `[ECO_SWITCH_CMD]`   | Recommended    | Switch the active runtime version             |
| `[ECO_INSTALL_CMD]`  | Recommended    | Install a specific runtime version            |

---

## Environment Verification Commands

| Placeholder           | Must Implement | Description                                  |
|-----------------------|----------------|----------------------------------------------|
| `[ECO_ENV_CHECK_CMD]` | Yes            | Print current environment variables and PATH |
| `[ECO_HOME]`          | Yes            | Environment variable name for the tool's home directory |
| `[ECO_BIN_PATH]`      | Recommended    | Path to the runtime binaries directory       |

---

## Alternative Environments

Describe how this adapter behaves (or should be skipped) when the project runs
in an alternative environment:

- **Docker**: If the runtime is managed inside a container, this adapter may
  not apply. Note whether `[ECO_TOOL_NAME]` is expected inside the container.
- **Nix / devcontainer**: If the runtime is pinned by a Nix flake or devcontainer
  spec, skip ecosystem version switching. Verification commands may still apply.
- **CI environment**: Environment variables may differ from local. Note any
  CI-specific overrides here.

---

## Initial Environment Verification Workflow

Run these checks at the start of a session (after loading this adapter) to
confirm the environment is healthy before beginning development:

1. Execute `[ECO_VERSION_CMD]` to confirm the runtime manager is available.
2. Execute `[ECO_ENV_CHECK_CMD]` to confirm `[ECO_HOME]` and `[ECO_BIN_PATH]`
   are set correctly in the current shell session.
3. Verify that the runtime binary (compiler/interpreter) is reachable on PATH.
4. If any check fails, report the issue to the user before proceeding.

---

## Extensibility

To support a new runtime version manager, create a new file
`ecosystem_<name>.md` following this template, and update the Initialization
Phase in `SKILL.md` (Step 2.5) to detect and load it.

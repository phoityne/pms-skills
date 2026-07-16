# Ecosystem Adapter: ghcup

This adapter defines commands for managing GHC/Cabal versions via ghcup,
and for verifying the Haskell runtime environment before development begins.

---

## Ecosystem Identity

| Placeholder       | Value    | Description               |
|-------------------|----------|---------------------------|
| `[ECO_TOOL_NAME]` | `ghcup`  | Runtime version manager   |

---

## Version Management Commands

| Placeholder          | Value                    | Description                                      |
|----------------------|--------------------------|--------------------------------------------------|
| `[ECO_VERSION_CMD]`  | `ghcup list`             | List installed GHC, cabal, HLS versions          |
| `[ECO_LIST_CMD]`     | `ghcup list`             | List all available versions (installed + remote) |
| `[ECO_SWITCH_CMD]`   | `ghcup set ghc <ver>`    | Switch the active GHC version                    |
| `[ECO_INSTALL_CMD]`  | `ghcup install ghc <ver>`| Install a specific GHC version                   |

---

## Environment Verification Commands

| Placeholder           | Value          | Description                                       |
|-----------------------|----------------|---------------------------------------------------|
| `[ECO_ENV_CHECK_CMD]` | `ghcup env`    | Print environment variables set by ghcup          |
| `[ECO_HOME]`          | `GHCUP_HOME`   | Environment variable for ghcup's home directory   |
| `[ECO_BIN_PATH]`      | `%GHCUP_HOME%\bin` (Windows) | Path to ghcup-managed binaries      |

---

## Alternative Environments

- **Docker**: If GHC is pre-installed inside the container, ghcup may not be
  present. Skip this adapter and verify GHC directly with `ghc --version`.
- **Nix / devcontainer**: Runtime is pinned by the Nix flake or devcontainer
  spec. Skip version switching; `ghcup env` may still verify PATH.
- **CI (GitHub Actions, etc.)**: Use `haskell-actions/setup` instead of ghcup.
  Environment variables differ; skip `[ECO_HOME]` check.

---

## Initial Environment Verification Workflow

Run these checks once at the start of each session (immediately after loading
this adapter) to confirm the environment is healthy:

1. Execute `ghcup list` via `agent-proc-write`.
   Poll `agent-proc-read` to confirm ghcup is installed and at least one
   GHC version is marked as `set`.

2. Execute `ghcup env` via `agent-proc-write`.
   Poll `agent-proc-read` to confirm `GHCUP_HOME` is set and the ghcup
   bin directory appears in PATH.

3. Execute `ghc --version` via `agent-proc-write`.
   Poll `agent-proc-read` to confirm the GHC binary is reachable on PATH.

4. Execute `cabal --version` via `agent-proc-write`.
   Poll `agent-proc-read` to confirm cabal is reachable on PATH.

5. If any check fails, report the specific failure to the user and stop.
   Do not proceed with development until the environment is healthy.

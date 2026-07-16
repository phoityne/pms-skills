# VCS Adapter: Git

This adapter defines all git commands and workflows used during project setup
and day-to-day development.

---

## VCS Identity

| Placeholder       | Value  | Description  |
|-------------------|--------|--------------|
| `[VCS_TOOL_NAME]` | `git`  | VCS tool     |

---

## Repository Lifecycle Commands

| Placeholder        | Value                         | Description                             |
|--------------------|-------------------------------|-----------------------------------------|
| `[VCS_INIT_CMD]`   | `git init`                    | Initialize a new repository             |
| `[VCS_STATUS_CMD]` | `git status`                  | Show working tree status                |
| `[VCS_DIFF_CMD]`   | `git diff`                    | Show unstaged changes                   |
| `[VCS_ADD_CMD]`    | `git add .`                   | Stage all changes                       |
| `[VCS_COMMIT_CMD]` | `git commit -m "<msg>"`       | Commit staged changes with a message    |
| `[VCS_LOG_CMD]`    | `git log --oneline`           | Show condensed commit history           |

---

## Branch Management Commands

| Placeholder            | Value               | Description                              |
|------------------------|---------------------|------------------------------------------|
| `[VCS_BRANCH_CMD]`     | `git branch`        | List branches and show current branch    |
| `[VCS_SWITCH_CMD]`     | `git switch -c`     | Create and switch to a new branch        |
| `[VCS_DEFAULT_BRANCH]` | `main`              | Default branch name                      |

---

## Remote Repository Commands

| Placeholder            | Value                                  | Description                          |
|------------------------|----------------------------------------|--------------------------------------|
| `[VCS_REMOTE_ADD_CMD]` | `git remote add origin <url>`          | Register a remote repository         |
| `[VCS_PUSH_CMD]`       | `git push -u origin main`              | Push commits to remote               |

---

## Project Setup Integration

| Placeholder                | Value               | Description                                          |
|----------------------------|---------------------|------------------------------------------------------|
| `[VCS_GITIGNORE_TEMPLATE]` | See content below   | Haskell/cabal-specific .gitignore content            |
| `[VCS_INITIAL_COMMIT_MSG]` | `Initial commit`    | Commit message for the first commit                  |

### .gitignore Content

```
dist-newstyle/
.ghc.environment.*
*.hi
*.o
*.dyn_hi
*.dyn_o
.hie/
cabal.project.local
cabal.project.local~
.HTF/
```

---

## Repository Initialization Workflow

Invoked by `skills/skill_project_setup.md` as part of project initialization:

1. Execute `git init` via `agent-proc-write` in the project directory.
   Poll `agent-proc-read` to confirm "Initialized empty Git repository".

2. Write the `.gitignore` content above to `.gitignore` using
   `pms-local-mcp-server:pms-replace-file` (or create with `pms-write-file`
   if the file does not yet exist).

3. Proceed to toolchain initialization (`cabal init --non-interactive`).

4. After the first build succeeds:
   - Execute `git add .` via `agent-proc-write`.
   - Execute `git commit -m "Initial commit"` via `agent-proc-write`.
   - Poll `agent-proc-read` to confirm the commit completed.

---

## Development Workflow Integration

**Before each coding session**: Run `git status` to confirm the working tree
state and identify any uncommitted changes.

**After a successful build**: Stage and commit changes:
1. `git diff` — review changes
2. `git add .` — stage all
3. `git commit -m "<descriptive message>"` — commit

**For feature work**: Create a branch before starting:
```
git switch -c feature/<name>
```
Merge or push when the feature is complete.

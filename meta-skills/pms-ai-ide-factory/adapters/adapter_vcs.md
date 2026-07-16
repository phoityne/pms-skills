# VCS Adapter Template: adapter_vcs_<vcs>.md

This template defines the contract that every VCS adapter must fulfill.
Copy this file, rename it to `adapter_vcs_<your_vcs>.md` (e.g.,
`adapter_vcs_git.md`), and fill in all placeholder values for the target
version control system.

The VCS adapter is responsible for **source history management** and
**repository lifecycle operations**. It is intentionally separate from the
toolchain adapter (build/test) and the ecosystem adapter (runtime versions),
because VCS operations are orthogonal to the build tool in use.

---

## VCS Identity

| Placeholder | Must Implement | Description |
|-------------|---------------|-------------|
| `[VCS_TOOL_NAME]` | Yes | Name of the VCS tool (e.g., `git`) |

---

## Repository Lifecycle Commands

| Placeholder | Must Implement | Description |
|-------------|---------------|-------------|
| `[VCS_INIT_CMD]` | Yes | Initialize a new repository in the current directory (e.g., `git init`) |
| `[VCS_STATUS_CMD]` | Yes | Show working tree status (e.g., `git status`) |
| `[VCS_DIFF_CMD]` | Yes | Show changes not yet staged (e.g., `git diff`) |
| `[VCS_ADD_CMD]` | Yes | Stage all changes for commit (e.g., `git add .`) |
| `[VCS_COMMIT_CMD]` | Yes | Commit staged changes with a message (e.g., `git commit -m "<msg>"`) |
| `[VCS_LOG_CMD]` | Recommended | Show condensed commit history (e.g., `git log --oneline`) |

---

## Branch Management Commands

| Placeholder | Must Implement | Description |
|-------------|---------------|-------------|
| `[VCS_BRANCH_CMD]` | Recommended | List branches and show current branch (e.g., `git branch`) |
| `[VCS_SWITCH_CMD]` | Recommended | Create and switch to a new branch (e.g., `git switch -c <branch>`) |
| `[VCS_DEFAULT_BRANCH]` | Recommended | Default branch name used on `[VCS_INIT_CMD]` (e.g., `main`) |

---

## Remote Repository Commands

| Placeholder | Must Implement | Description |
|-------------|---------------|-------------|
| `[VCS_REMOTE_ADD_CMD]` | Optional | Register a remote repository (e.g., `git remote add origin <url>`) |
| `[VCS_PUSH_CMD]` | Optional | Push commits to the remote (e.g., `git push -u origin main`) |

---

## Project Setup Integration

These placeholders are consumed by `skills/skill_project_setup.md` during
the repository initialization workflow.

| Placeholder | Must Implement | Description |
|-------------|---------------|-------------|
| `[VCS_GITIGNORE_TEMPLATE]` | Yes | Language- and toolchain-specific `.gitignore` content to write at project init time |
| `[VCS_INITIAL_COMMIT_MSG]` | Recommended | Commit message for the first commit (e.g., `"Initial commit"`) |

---

## Repository Initialization Workflow

This workflow is invoked by `skills/skill_project_setup.md` after the project
directory is created and before the toolchain is initialized.

1. Execute `[VCS_INIT_CMD]` in the project directory via `agent-proc-write`.
   Poll `agent-proc-read` to confirm the repository was created successfully.

2. Write `[VCS_GITIGNORE_TEMPLATE]` content to `.gitignore` using
   `[EDITOR_EDIT_TOOL]`.

3. Proceed to toolchain initialization (`[INIT_CMD]`).

4. After the first build succeeds, stage and commit all generated files:
   - Execute `[VCS_ADD_CMD]` via `agent-proc-write`.
   - Execute `[VCS_COMMIT_CMD]` with `[VCS_INITIAL_COMMIT_MSG]` via
     `agent-proc-write`.
   - Poll `agent-proc-read` to confirm the commit completed.

---

## Development Workflow Integration

During normal development (outside of initial setup), the following pattern
applies before and after each coding session:

**Before coding**: Run `[VCS_STATUS_CMD]` to confirm the working tree state.

**After a successful build**: Stage and commit changes:
1. `[VCS_DIFF_CMD]` — review changes
2. `[VCS_ADD_CMD]` — stage all
3. `[VCS_COMMIT_CMD]` — commit with a descriptive message

**For feature work**: Create a branch with `[VCS_SWITCH_CMD]` before starting,
and merge or push when done.

---

## Extensibility

To support a new VCS (e.g., Mercurial, Fossil), create a new file
`adapter_vcs_<name>.md` following this template. Update the Initialization
Phase in `SKILL.md` (Step 4) to detect and load the appropriate adapter.

# Skill: Project Setup

## 1. Purpose

This skill defines the workflow for initializing a new Haskell project from
scratch using cabal, including git repository initialization. It covers
directory creation, version control setup, toolchain initialization, and the
first build verification.

---

## 2. Prerequisites

Before starting, confirm the following with the user if not already known:

- **Project name**: the directory name and package name (e.g., `my-app`)
- **Project root path**: the parent directory where the project folder will be
  created (e.g., `C:/work/haskell`)
- **Project type**: library, executable, or both

Toolchain is fixed to cabal (`adapters/adapter_toolchain_cabal.md`) and VCS is
fixed to git (`adapters/adapter_vcs_git.md`); no toolchain/VCS question is
needed.

---

## 3. Project Initialization Workflow

### Step 1: Create and move to the project directory

```
mkdir <PROJECT_ROOT>/<project-name>   ([INIT_MKDIR_CMD])
cd <PROJECT_ROOT>/<project-name>      ([INIT_CD_CMD])
```

Use `agent-proc-write` to execute these shell commands in the active
`pty-mcp-server` session. Poll `agent-proc-read` to confirm completion.

### Step 2: Initialize the git repository

1. Execute `git init` (`[VCS_INIT_CMD]`) via `agent-proc-write`.
   Poll `agent-proc-read` to confirm "Initialized empty Git repository"
   appears and a `.git/` folder now exists.
2. Write the Haskell/cabal-specific `.gitignore` content
   (`[VCS_GITIGNORE_TEMPLATE]`, defined in `adapters/adapter_vcs_git.md`) to
   `.gitignore` using `pms-local-mcp-server:pms-write-file` (the file does
   not exist yet at this point).

### Step 3: Initialize the toolchain

Execute `cabal init --non-interactive` (`[INIT_CMD]`) via `agent-proc-write`.
Poll `agent-proc-read` until the command completes. `--non-interactive`
avoids prompts entirely, so no prompt-handling loop is required.

After initialization:

1. Read the generated `.cabal` file with `[EDITOR_READ_TOOL]`.
2. Add a `library` stanza and a `test-suite` stanza (using `hspec`) with
   `[EDITOR_EDIT_TOOL]`, following the "Adding hspec to a new project"
   section in `adapters/adapter_toolchain_cabal.md`.

### Step 4: Verify the generated project structure

Use `[EDITOR_READ_TOOL]` to confirm the following files exist:

- The project manifest (`.cabal` file)
- `app/Main.hs` or `src/Lib.hs` (depending on project type)
- `test/Spec.hs` (if the hspec test-suite stanza was added in Step 3)

If verification fails, analyze the output from Step 3 and correct before
proceeding.

### Step 5: First build

Execute `cabal build` (`[BUILD_CMD]`) via `agent-proc-write`. Poll until
complete. The first build downloads and compiles dependencies — this may
take several minutes. Collect all output chunks with repeated
`agent-proc-read` calls.

On success, proceed to Step 6.
On failure, analyze the error output and correct the manifest before
retrying this step.

### Step 6: Initial commit

After the first build succeeds with zero errors:

1. Execute `git add .` (`[VCS_ADD_CMD]`) via `agent-proc-write`.
2. Execute `git commit -m "Initial commit"` (`[VCS_COMMIT_CMD]`, message
   value from `[VCS_INITIAL_COMMIT_MSG]`) via `agent-proc-write`.
3. Poll `agent-proc-read` to confirm the commit completed.
4. Optionally run `git log --oneline` (`[VCS_LOG_CMD]`) to confirm the
   commit is recorded, and report the generated project structure to the
   user.

### Step 7: Launch REPL (optional)

If the user wants to start developing immediately, execute `[START_REPL]`
(`cabal repl`) and confirm the `ghci> ` prompt appears before reporting
readiness.

---

## 4. Completion Checklist

- [ ] Project directory created at the specified path
- [ ] Git repository initialized (`.git/` exists)
- [ ] `.gitignore` written with cabal-specific ignore patterns
- [ ] Toolchain initialized (`[INIT_CMD]` completed without error)
- [ ] Project manifest (`.cabal` file) exists and is well-formed
- [ ] `[BUILD_CMD]` succeeds with zero errors
- [ ] Initial commit created (`[VCS_ADD_CMD]` → `[VCS_COMMIT_CMD]`)
- [ ] Project structure reported to the user

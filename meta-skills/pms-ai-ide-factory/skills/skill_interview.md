# skill_interview — Phase 1: Development Environment Interview

## Role

Collect all information needed to generate a concrete dev skill set.

The AI researches the latest ecosystem for the target language and
**proactively proposes the modern, optimal environment** as defaults.
The human only needs to respond when they want to override a default.

---

## Core Principle

> **AI proposes, human overrides.**
>
> Before asking any questions, the AI looks up the current state of the
> target language ecosystem (tools, test frameworks, version managers, etc.)
> and presents a complete, opinionated default configuration based on that
> research. The human confirms or overrides individual items.
>
> Do NOT ask open-ended questions like "What build tool do you use?"
> unless the AI genuinely cannot determine a reasonable default.

---

## Interview Steps

```
Step 1: Identify the target language
Step 2: Research and propose a complete environment configuration
Step 3: Confirm or override — one category at a time
Step 4: Confirm output path
Step 5: Present SESSION HANDOFF for final confirmation
```

---

## Step 1: Identify the Target Language

Ask only this single question:

```
"What language do you want to create a dev skill for?"
```

Once the language is identified, proceed immediately to Step 2 without
asking anything further.

---

## Step 2: Research and Propose a Complete Environment Configuration

**Before composing the proposal, search for current information** on the
following for the target language:

- Latest stable version and release cadence
- Dominant build tool(s) and their current best practice
- Most widely used test framework(s) in the community
- Runtime version manager (if one exists and is widely adopted)
- Most common editor/IDE used with AI agents (default: Zed)
- Standard VCS workflow (default: git + appropriate .gitignore)
- Target OS (ask if not already known from context)

Then present the full proposal in a single message:

```
"I researched the current [LANGUAGE] ecosystem. Here is the proposed
 environment configuration:

 ┌─ Skill Info ──────────────────────────────────────────────────────┐
 │  Skill name    : pms-<language>-dev-skill                         │
 │  Target OS     : <Windows / Unix/macOS>                           │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ Language & REPL ─────────────────────────────────────────────────┐
 │  REPL command  : <cmd>         (e.g. ghci, python, node)          │
 │  REPL prompt   : <prompt>      (e.g. "ghci> ", ">>> ")            │
 │  Reload cmd    : <cmd>         (e.g. :reload, importlib.reload())  │
 │  Type inspect  : <cmd>         (e.g. :type, type())               │
 │  Multiline     : <start/end>   (e.g. :{ / :}, indent-based)       │
 │  Debug start   : <cmd>         (e.g. :break, breakpoint())        │
 │  Step cmd      : <cmd>         (e.g. :step, n)                    │
 │  Breakpoint pattern : <regex>  (e.g. "Stopped at ", "(Pdb)")      │
 │  Error pattern      : <regex>  (e.g. "error:", "Error:")          │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ Build Tool ──────────────────────────────────────────────────────┐
 │  Tool          : <tool>        (e.g. cabal, cargo, uv)            │
 │  Build cmd     : <cmd>                                            │
 │  Test cmd      : <cmd>                                            │
 │  Init cmd      : <cmd>                                            │
 │  Detect file   : <file>        (e.g. *.cabal, Cargo.toml)         │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ Test Framework ──────────────────────────────────────────────────┐
 │  Framework     : <name>        (e.g. hspec, pytest, #[test])      │
 │  Dependency    : <package>     (e.g. hspec, pytest)               │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ Ecosystem / Version Manager ─────────────────────────────────────┐
 │  Tool          : <tool>        (e.g. ghcup, rustup, uv)           │
 │                  (if uv covers both build and version mgmt,        │
 │                   ecosystem adapter will be omitted)               │
 │  Version cmd   : <cmd>                                            │
 │  Env check cmd : <cmd>                                            │
 │  Home var      : <var>         (e.g. GHCUP_HOME, RUSTUP_HOME)     │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ Editor ──────────────────────────────────────────────────────────┐
 │  Editor        : Zed                                              │
 │  Open cmd      : zed                                              │
 │  Read tool     : pms-local-mcp-server:pms-read-file               │
 │  Edit tool     : pms-local-mcp-server:pms-replace-file            │
 │  Grep tool     : pms-local-mcp-server:pms-grep-file               │
 └───────────────────────────────────────────────────────────────────┘

 ┌─ VCS ─────────────────────────────────────────────────────────────┐
 │  Tool          : git                                              │
 │  Init cmd      : git init                                         │
 │  Default branch: main                                             │
 │  Initial commit: "Initial commit"                                 │
 │  .gitignore    :                                                  │
 │    <language/tool-specific ignore patterns>                       │
 └───────────────────────────────────────────────────────────────────┘

 Does this look good? If you want to change anything, please tell me
 which item(s) to update. Otherwise, just say 'OK' to proceed."
```

---

## Step 3: Confirm or Override

Wait for the user's response.

- **"OK" or no objections** → proceed to Step 4.
- **Override requested** → apply the change, reprint only the affected
  category with the updated value, and ask for re-confirmation of that
  category only.
- **Multiple overrides** → apply all at once, reprint all affected
  categories, and ask for final confirmation.

Do NOT re-present the full proposal after a minor override.
Only show the changed portion.

---

## Step 4: Confirm Output Path

```
"Where should the generated skill be saved?
 Default: work/pms-skills/generated-skills/

 Press Enter to accept, or type a custom path."
```

---

## Step 5: SESSION HANDOFF

After all confirmations are obtained, organize the results in the following
format and present it to the user for final confirmation before passing to
Phase 2 (skill generation).

```
OUTPUT_PATH: <output path>

SKILL_NAME: <skill-name>
TARGET_OS: <Windows / Unix/macOS>

LANG:
  language: <language>
  repl_cmd: <cmd>
  repl_prompt: "<prompt>"
  reload_cmd: "<cmd>"
  type_inspect: "<cmd>"
  multiline_start: "<cmd or 'n/a'>"
  multiline_end: "<cmd or 'n/a'>"
  debug_start: "<cmd>"
  step_cmd: "<cmd>"
  breakpoint_pattern: "<regex>"
  error_pattern: "<regex>"

TOOLCHAIN:
  tool: <tool>
  build_cmd: "<cmd>"
  test_cmd: "<cmd>"
  init_cmd: "<cmd>"
  repl_cmd: "<cmd>"
  detect_file: "<file>"

TEST:
  framework: <name>
  dependency: <package>

ECOSYSTEM:                          # omit entire block if not applicable
  tool: <tool>
  version_cmd: "<cmd>"
  env_check_cmd: "<cmd>"
  home_var: <VAR>

EDITOR:
  editor: Zed
  open_cmd: "zed"
  read_tool: pms-local-mcp-server:pms-read-file
  edit_tool: pms-local-mcp-server:pms-replace-file
  grep_tool: pms-local-mcp-server:pms-grep-file

VCS:
  tool: git
  init_cmd: "git init"
  gitignore: |
    <language/tool-specific ignore patterns>
  default_branch: main
  initial_commit_msg: "Initial commit"
```

Present this to the user and ask:

```
"This is the final configuration. Shall I proceed with skill generation?"
```

Proceed to Phase 2 only after explicit confirmation.

---

## Notes

- **Research first, ask second.** Always look up current ecosystem information
  before composing the proposal. Do not rely solely on training data for
  version numbers or tool recommendations — the ecosystem evolves.
- **Ecosystem adapter omission rule**: If the build tool also manages runtime
  versions (e.g., `uv` for Python, `cargo` + `rustup` where rustup is optional),
  note in the proposal whether the ecosystem adapter will be omitted and why.
- **Editor default**: Always default to Zed with pms-local-mcp-server tools
  unless the user explicitly requests otherwise.
- **VCS default**: Always default to git. The .gitignore content must be
  researched per language/toolchain — do not use a generic template.
- **Test framework**: Always propose the most widely adopted framework for the
  language as of the research date. State the framework name AND the package
  name to add as a dependency, as these sometimes differ.
- Do not proceed to Phase 2 without explicit user confirmation of the
  SESSION HANDOFF.

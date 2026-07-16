# pms-ai-ide-factory

A **meta skill** that generates language-specific AI-native IDE skills.

Where `pms-hs-cabal-project-skill` is a skill that an AI agent uses to write
Haskell code, `pms-ai-ide-factory` is the skill that *creates* such skills —
for any language. It sits one level above ordinary dev skills in the abstraction
hierarchy.

---

## The Three-Level Hierarchy

```
Meta Skill (this repository)
    pms-ai-ide-factory
    "A skill that produces skills"
         │
         │  generates
         ▼
Skill (class-level)
    pms-hs-cabal-project-skill   ← Haskell / cabal / GHCi
    pms-python-dev-skill         ← to be generated
    pms-rust-dev-skill           ← to be generated
    "A skill that produces software"
         │
         │  used by AI to build
         ▼
Instance (object-level)
    your-haskell-app/
    your-python-service/
    your-rust-library/
    "The actual software"
```

This mirrors the relationship between metaclass, class, and instance in
object-oriented type theory:

| OOP concept | Skill equivalent | Role |
|-------------|-----------------|------|
| metaclass | `pms-ai-ide-factory` | Defines how classes (skills) are created |
| class | `pms-hs-cabal-project-skill` | Defines how instances (software) are built |
| instance | `your-haskell-app/` | The concrete artifact that gets produced |

An AI agent that reads `pms-ai-ide-factory/SKILL.md` does not write application
code. It interviews the user and writes *another skill* — which a second AI
agent then uses to write application code.

---

## What This Skill Does

`pms-ai-ide-factory` guides an AI agent through three phases:

**Phase 1 — Information Collection**
The agent interviews the user across six categories: skill identity, language
(REPL commands, debugger, error patterns), build toolchain, ecosystem version
manager, editor (MCP tool bindings), and VCS (git workflow, `.gitignore`).
One category at a time, with confirmation at each step.

**Phase 2 — File Generation**
Using the collected information, the agent reads each template from `adapters/`
and `skills/`, then writes the corresponding specialized file into a new
`pms-<language>-dev-skill/` package.

**Phase 3 — Verification**
The agent self-checks every generated file against a completion checklist
before reporting success.

---

## Requirements

This skill has a hard dependency on
**[pty-mcp-server](https://hackage.haskell.org/package/pty-mcp-server)**.

`pms-ai-ide-factory` itself does not use pty-mcp-server directly — it
generates documents, not running processes. However, every skill it produces
is built around pty-mcp-server as its REPL backbone. The factory is
meaningless without the runtime it targets.

| Tool | Role in generated skills |
|------|--------------------------|
| `agent-proc-run` | Spawn a persistent shell or REPL process (PTY session) |
| `agent-proc-write` | Send a command to the running process |
| `agent-proc-read` | Non-blocking poll of process output |
| `agent-proc-terminate` | Kill the process and reset state |

### Installation

- [pty-mcp-server (Hackage)](https://hackage.haskell.org/package/pty-mcp-server)
- [pty-mcp-server (GitHub)](https://github.com/phoityne/pty-mcp-server)

---

## File Structure

```
pms-ai-ide-factory/
│
├── SKILL.md                          ← Meta skill entry point
│
├── adapters/                         ← Abstract adapter templates (language-agnostic)
│   ├── adapter_lang.md               ← Language adapter contract (REPL commands, debugger)
│   ├── adapter_toolchain.md          ← Toolchain adapter contract (build/test/init)
│   ├── adapter_ecosystem.md          ← Ecosystem adapter contract (version manager)
│   ├── adapter_editor.md             ← Editor adapter contract (MCP tool names)
│   └── adapter_vcs.md                ← VCS adapter contract (git workflow, .gitignore)
│
└── skills/                           ← Skill templates and interview/generation logic
    ├── skill_interview.md            ← Phase 1: structured user interview
    ├── skill_project_setup.md        ← Project init workflow template
    ├── skill_repl_dev.md             ← REPL-driven development template
    ├── skill_coding.md               ← Code generation loop template
    └── skill_debugging.md            ← Interactive debugging template
```

Every file under `adapters/` and `skills/` uses placeholders
(`[CMD_RELOAD]`, `[BUILD_CMD]`, `[VCS_INIT_CMD]`, etc.) instead of concrete
commands. The factory agent fills these placeholders with language-specific
values to produce a working skill.

---

## What Gets Generated

Running this skill produces a complete `pms-<language>-dev-skill/` package:

```
pms-<language>-dev-skill/
│
├── SKILL.md                             ← Agent entry point (language-specific)
│
├── adapters/
│   ├── adapter_lang_<language>.md       ← REPL command table
│   ├── adapter_toolchain_<tool>.md      ← Build tool command table
│   ├── adapter_ecosystem_<manager>.md   ← Version manager commands (optional)
│   ├── adapter_editor_<editor>.md       ← Editor MCP tool bindings
│   └── adapter_vcs_<vcs>.md             ← VCS command table + .gitignore
│
└── skills/
    ├── skill_project_setup.md           ← Init workflow (VCS-integrated)
    ├── skill_repl_dev.md                ← REPL exploration workflow
    ├── skill_coding.md                  ← RDD coding loop
    └── skill_debugging.md               ← Debugger workflow
```

The reference implementation of this output is
**[pms-hs-cabal-project-skill](../../concrete-skills/pms-hs-cabal-project-skill/)** —
a complete, working example of what the factory produces (Haskell / cabal / GHCi / Zed).

---

## The Adapter Model

Every generated skill is composed of five adapters that together define the
concrete environment:

| Adapter | Abstracts | Examples |
|---------|-----------|---------|
| `adapter_lang` | REPL commands and debugger | GHCi, Python, Node.js, IEx |
| `adapter_toolchain` | Build, test, and project init | cabal, cargo, npm, poetry |
| `adapter_ecosystem` | Runtime version management | ghcup, rustup, nvm, pyenv |
| `adapter_editor` | MCP tool names for file I/O | Zed, VSCode, Neovim |
| `adapter_vcs` | Source history and repo lifecycle | git |

The `SKILL.md` entry point loads all relevant adapters before routing to a
skill module. No command is ever hard-coded in `SKILL.md` or the skill
modules — every concrete command lives in an adapter.

---

## The VCS Adapter

Unlike the other adapters, `adapter_vcs` is **always included** in every
generated skill. Every project managed by a generated skill is assumed to be a
git repository.

The VCS adapter integrates into `skill_project_setup.md` to produce a
VCS-aware initialization workflow:

```
1. Create project directory
2. git init                        ← VCS adapter
3. Write .gitignore                ← VCS adapter
4. Initialize toolchain (cabal init, cargo init, …)
5. First build
6. Initial commit                  ← VCS adapter
7. Launch REPL (optional)
```

During normal development, the generated skill also guides the agent to
review diffs, stage changes, and commit after each successful build.

---

## Design Philosophy

### Why a meta skill?

A dev skill encodes the knowledge needed to work in one language. A meta skill
encodes the knowledge needed to *create* that knowledge for any language.
Without a meta skill, each new language skill would be hand-crafted from
scratch with no shared structure. With a meta skill, the factory ensures every
generated skill has the same architecture, the same adapter contracts, and the
same VCS discipline.

### Why separate adapters?

Each adapter handles one orthogonal concern. The language adapter does not know
which editor is in use. The toolchain adapter does not know which VCS is in
use. The editor adapter does not know which language is being compiled. This
separation means a skill for a new editor can be added without touching the
language or toolchain adapters, and vice versa.

### Why pty-mcp-server at the center?

Standard MCP tool calls are stateless. A GHCi (or Python, or Node.js) session
is inherently stateful — it accumulates loaded modules, bindings, and
breakpoints across many interactions. pty-mcp-server provides the PTY session
model that bridges these two worlds, giving the AI agent a persistent,
interactive terminal that behaves exactly as a human developer's terminal would.

---

## Relationship to pms-hs-cabal-project-skill

`pms-hs-cabal-project-skill` is the **reference implementation** of this
factory's output. It is a complete, working skill for Haskell development
(cabal / GHCi / Zed) and serves as the structural baseline to compare against
when verifying a newly generated skill.

```
pms-ai-ide-factory   →  generated  →  pms-hs-cabal-project-skill  ✓ (Haskell / cabal / GHCi)
                     →  generated  →  pms-python-dev-skill         (future)
                     →  generated  →  pms-rust-dev-skill           (future)
```

---

## Links

- [pty-mcp-server (Hackage)](https://hackage.haskell.org/package/pty-mcp-server)
- [pty-mcp-server (GitHub)](https://github.com/phoityne/pty-mcp-server)
- [pms-hs-cabal-project-skill](../../concrete-skills/pms-hs-cabal-project-skill/) — reference output of this factory

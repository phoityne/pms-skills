# Toolchain Adapter: Haskell / Cabal

This adapter defines all cabal build and project management commands.

---

## REPL Commands

| Placeholder           | Value          | Description                                          |
|-----------------------|----------------|------------------------------------------------------|
| `[START_REPL]`        | `cabal repl`   | Launch GHCi via cabal (loads the default component)  |
| `[START_REPL_TARGET]` | `cabal repl <target>` | Launch GHCi for a specific component (e.g., `cabal repl lib:myproject`) |
| `[REPL_RELOAD_CMD]`   | `:reload`      | Reload source files in the active GHCi session       |

---

## Build Commands

| Placeholder           | Value              | Description                                      |
|-----------------------|--------------------|--------------------------------------------------|
| `[BUILD_CMD]`         | `cabal build`      | Build the entire project                         |
| `[BUILD_TARGET_CMD]`  | `cabal build <target>` | Build a specific component                   |
| `[CLEAN_CMD]`         | `cabal clean`      | Remove build artifacts (dist-newstyle/)          |
| `[UPDATE_CMD]`        | `cabal update`     | Refresh the Hackage package index                |

---

## Test Commands

| Placeholder            | Value                                                      | Description                          |
|------------------------|------------------------------------------------------------|--------------------------------------|
| `[TEST_CMD]`           | `cabal test --test-show-details=direct`                    | Run all test suites                  |
| `[TEST_SUITE_CMD]`     | `cabal test <suite-name> --test-show-details=direct`       | Run a specific test suite            |
| `[TEST_VERBOSE_CMD]`   | `cabal test --test-show-details=direct --test-option=-v`   | Run tests with verbose hspec output  |
| `[TEST_FRAMEWORK]`     | `hspec`                                                    | Test framework name                  |
| `[TEST_FRAMEWORK_DEP]` | `hspec, hspec-discover`                                    | Packages to add as test dependencies |

---

## Dependency Management Workflow

To add a new dependency to the project:

1. Read the `.cabal` file with `[EDITOR_READ_TOOL]`.
2. Add the package name under the appropriate `build-depends:` stanza
   using `[EDITOR_EDIT_TOOL]`.
3. Execute `[UPDATE_CMD]` (`cabal update`) to refresh the package index.
4. Execute `[BUILD_CMD]` (`cabal build`) to resolve and build the dependency.
5. After a successful build, restart GHCi with `[START_REPL]` to make
   the new package available in the REPL session.

### Adding hspec to a new project

Add the following under the `test-suite` stanza in the `.cabal` file:

```cabal
test-suite <project>-test
  type:             exitcode-stdio-1.0
  hs-source-dirs:   test
  main-is:          Spec.hs
  build-depends:
      base
    , <project>
    , hspec        >= 2.7
    , hspec-discover >= 2.7
  build-tool-depends: hspec-discover:hspec-discover
  default-language: Haskell2010
```

Create `test/Spec.hs` with:

```haskell
{-# OPTIONS_GHC -F -pgmF hspec-discover #-}
```

---

## Project Setup Commands

| Placeholder        | Value                      | Description                                         |
|--------------------|----------------------------|-----------------------------------------------------|
| `[INIT_MKDIR_CMD]` | `mkdir`                    | Create the project directory                        |
| `[INIT_CD_CMD]`    | `cd`                       | Move into the project directory                     |
| `[INIT_CMD]`       | `cabal init --non-interactive` | Initialize a cabal project non-interactively    |
| `[INIT_CMD_HERE]`  | `cabal init --non-interactive` | Same — creates project in current directory     |

### Interactive Initialization Notes

Using `--non-interactive` avoids prompts entirely. Cabal will generate a
minimal `.cabal` file with an executable stanza. After initialization:

1. Read the generated `.cabal` file with `[EDITOR_READ_TOOL]`.
2. Add a `library` stanza and a `test-suite` stanza (with hspec) using
   `[EDITOR_EDIT_TOOL]`.
3. Run `[BUILD_CMD]` to verify the setup builds cleanly.

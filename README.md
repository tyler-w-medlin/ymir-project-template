# ymir-project-template

*Every world starts with a giant corpse. Every project starts here.*

Ymir is a starting point for a new project developed together with an LLM agent. It has no stack. It provides:

- **a documentation system** where each kind of content has one home (`template/decisions/DD-01`);
- **an engineering baseline:** tracked work, a foundation gate before feature code, required tests and linting, go-task, and a maintained `setup.sh` (`template/decisions/DD-02`, `DD-03`);
- **an agent guide** (`template/AGENTS.md`, with `CLAUDE.md` symlinked to it) and workflow prompts (`template/prompts/`).

## Starting a project

```bash
curl -fsSL https://raw.githubusercontent.com/tyler-w-medlin/ymir-project-template/main/install.sh | bash -s -- my-project
```

This creates `./my-project` from [`template/`](template/), records the template commit it came from in the project's `NOTICE`, and runs `git init`. Add `--setup` to run the project's `./setup.sh` straight after (macOS, installs Homebrew packages).

Then open an agent session in `my-project`. The agent sees `BOOTSTRAP.md` and walks you through naming the project, choosing its license, connecting or setting up a work tracker, and drafting the vision. After that, talk through the idea, and whenever something is settled, ask the agent to capture it (`prompts/capture.md`).

| Variable | Default | Use |
|---|---|---|
| `YMIR_REF` | `main` | Install from another branch, tag, or commit |
| `YMIR_REPO` | `tyler-w-medlin/ymir-project-template` | Install from a fork |
| `YMIR_SOURCE` | — | Install from a local checkout instead of GitHub |

## This repo

```
ymir-project-template/
├── template/      # Everything a new project starts with. install.sh copies it as-is
├── install.sh     # The installer behind the one-liner
├── tests/         # Tests for install.sh
├── AGENTS.md      # Guide for agents working on Ymir itself (CLAUDE.md links to it)
├── Taskfile.yaml  # lint and test for this repo
└── Brewfile       # Tools for this repo: go-task, reuse, shellcheck
```

Working on Ymir:

```bash
brew bundle
task lint
task test
```

## License

- Code and configuration: [Apache 2.0](LICENSES/Apache-2.0.txt)
- Documentation, including the template's `docs/`, `decisions/`, `prompts/`, and agent guides: [CC BY 4.0](LICENSES/CC-BY-4.0.txt)

Ymir follows the [REUSE specification](https://reuse.software): every file declares its license, through `REUSE.toml` or its own header.

Projects started from Ymir keep a `NOTICE` that credits ymir-project-template and records the commit they started from.

<!-- template:start -->
# ymir-project-template

*Every world starts with a giant corpse. Every project starts here.*

Ymir is a starting point for a new project developed together with an LLM agent. It has no stack. It provides:

- **a documentation system** where each kind of content has one home (`decisions/DD-01`);
- **an engineering baseline:** tracked work, a foundation gate before feature code, required tests and linting, go-task, and a maintained `setup.sh` (`decisions/DD-02`, `DD-03`);
- **an agent guide** (`AGENTS.md`, with `CLAUDE.md` symlinked to it) and workflow prompts (`prompts/`).

### Starting a project

1. Create a repo from this template, or clone it and start a fresh git history. Don't copy the files by hand: a plain copy can turn the agent symlinks into files.
2. Open an agent session in it. The agent sees `BOOTSTRAP.md` and walks you through naming the project, choosing its license, connecting or setting up a work tracker, and drafting the vision.
3. Talk through the idea. Whenever something is settled, ask the agent to capture it (`prompts/capture.md`).

Bootstrap removes this section and `BOOTSTRAP.md`, leaving the project's own README below.

### License

- Code and configuration: [Apache 2.0](LICENSES/Apache-2.0.txt)
- Documentation, including `docs/`, `decisions/`, `prompts/`, and the agent guide: [CC BY 4.0](LICENSES/CC-BY-4.0.txt)

Ymir follows the [REUSE specification](https://reuse.software): every file declares its license, through `REUSE.toml` or its own header.

Projects started from Ymir keep a `NOTICE` that credits ymir-project-template. Bootstrap writes it.

---
<!-- template:end -->

# {{PROJECT_NAME}}

{{PROJECT_PITCH}}

## Getting started

```bash
./setup.sh
task
```

- What the project is for: [`docs/vision.md`](docs/vision.md)
- The design: [`docs/README.md`](docs/README.md)
- Decisions, and the questions still open: [`decisions/README.md`](decisions/README.md)
- Working in this repo, for people and agents: [`AGENTS.md`](AGENTS.md)

# DD-03 — Work is tracked in tickets

| | |
|---|---|
| **Status** | Decided |
| **Date** | {{BOOTSTRAP_DATE}} |
| **Weight** | 🟡 |
| **Related** | DD-01 (open work lives in the tracker), DD-02 (the first build ticket) |

## Context

Work with an LLM agent spans many sessions, and each session starts with no memory of the last. Without a durable record, scope drifts, decisions made mid-task are lost, and a fresh session re-derives what was already agreed. `TODO` comments without a ticket pile up with no owner.

A tracker that lives on a hosted service brings an account, a dependency, and a place where project data leaves the developer's machine. A small project rarely needs that.

## Decisions

### 1. Work is tracked in a ticket tracker

Every piece of work bigger than a single sitting has a ticket. Every open decision's owner is a ticket. Every `TODO` in code or docs names a ticket. The tracker, its workspace, and its projects are recorded in `AGENTS.md` § *Work Tracking* when the project is bootstrapped.

### 2. The developer's own tracker comes first

If the developer already uses a tracker, the project uses it, in a project or projects of its own.

### 3. Otherwise, a local tracker: Backlog.md by default

With no existing tracker, the project sets up a local one. The default is Backlog.md:

- it needs no server or account;
- its tickets are Markdown files in the repo (`backlog/`), versioned with the code they describe;
- any agent can read them as plain files, and changes go through its CLI, or the MCP server for tools that use one, which keep metadata and relations intact;
- it has a terminal board and a local web board for people.

### 4. Opting out is explicit

A project can run without a tracker only if the developer says so. Then no `TODO` is written, open decisions have no owner, and a gap is raised with the developer instead of being recorded.

### 5. One ticket format, whatever the tracker

Tickets, handoffs, and changes to scope follow [Work Tracking](../docs/work-tracking.md) in every tracker. In short:

- the description is the ticket's only statement of current scope, and a dated *Changes* line records each change to it;
- a multi-session ticket keeps its latest handoff and nothing older.

## Options considered

As evaluated in 2026-11:

| Option | What it is | Why not the default |
|---|---|---|
| **Kaneo** | Self-hosted web tracker (Docker) with workspaces, projects, relations, and an MCP server | A good choice for a developer who already runs it, or who wants one tracker across many projects. As a default it means running a service and its database. |
| **git-bug** | Issues stored as git objects in the repo, with a CLI, a terminal UI, a web UI, and bridges to GitHub and GitLab | Tickets live outside the working tree, so an agent needs its CLI to read one. Sync is through git refs, which is less familiar. |
| **Beads** | An agent-first tracker synced through git, with a dependency graph and "what's ready" queries | Built for agents' own task memory more than for tickets a person reads and shapes. Its human-facing UI is thin. |
| **Plane, Vikunja, Leantime** | Full self-hosted project-management web apps | Heavy for one developer: a service, a database, and upgrades to keep up with. |
| **Taskwarrior** | A personal command-line task list | Built for to-dos, not tickets with long descriptions, relations, and handoffs. |
| **GitHub Issues, Linear, Jira** | Hosted trackers | Not local. They're fine as the developer's existing tracker under decision 2. |
| **`TODO` comments and a `TODO.md`** | No tracker | No relations, status, or handoffs, and they're exactly the duplication DD-01 removes. This is what opting out (decision 4) amounts to. |

## Consequences

- Bootstrap asks about the tracker before anything else is designed.
- A Backlog.md project's tickets are in its git history. A ticket's text is reviewed like any other change.
- The ticket format is tracker-neutral. Where a tracker has no comments, the handoff lives in the ticket body ([Work Tracking § Handoffs](../docs/work-tracking.md#handoffs)).
- A project that opted out can adopt a tracker later by a new ADR. Its gaps then become tickets.

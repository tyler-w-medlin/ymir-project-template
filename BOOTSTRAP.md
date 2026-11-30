# Bootstrap

One-time steps that turn this template into a new project. An agent follows them with the developer. The last step deletes this file.

Work through the steps in order. Ask one group of questions at a time, and show the developer each change before making it.

## 1. Confirm

Tell the developer the repo hasn't been bootstrapped yet, and confirm they want to do it now. If they don't, stop. Every other instruction in `AGENTS.md` still applies.

Then check the agent links: `CLAUDE.md` should be a symlink to `AGENTS.md`, and `.claude/commands` a symlink to `../prompts` (DD-01 decision 7). Copying the template by hand can turn them into plain files, which then drift. If either isn't a symlink, have the developer run `./setup.sh` now: it replaces an identical copy with the link, and reports one that has changed.

If the developer brought an idea or starter document, read it before step 2 and use it as input throughout. Treat its leads as leads, not decisions.

## 2. Name the project

Ask for:

| Placeholder | Meaning | Example |
|---|---|---|
| `{{PROJECT_NAME}}` | Display name | Nuestro Amor |
| `{{PROJECT_SLUG}}` | Repo and directory name, kebab-case | `nuestro-amor` |
| `{{PROJECT_PITCH}}` | One or two sentences: what it is and who it's for | A shared daily checklist and notes app for two people on iPhone. |

`{{BOOTSTRAP_DATE}}` is today's date, `YYYY-MM-DD`.

Replace every placeholder in the repo. Search for `{{` to find them, and leave the `{{TRACKER_*}}` ones for step 4. Afterwards, nothing matching `{{` should remain except in this file.

## 3. License

The template's own material stays under its licenses whatever the project chooses: Apache 2.0 for code and config, CC BY 4.0 for documentation. This step sets the license for the project's own work, and keeps the credit the template's licenses require ([Development § Licensing](docs/development.md#licensing)).

Ask for:

- **The copyright holder:** a person's or organisation's name.
- **The project's license**, or "proprietary / all rights reserved". If they're unsure, offer the template's own pairing (Apache 2.0 for code, CC BY 4.0 for docs), or MIT, and explain the difference in a sentence each.
- **Whether to keep REUSE compliance** (`reuse lint` in `task lint`). Recommend keeping it.

Then:

1. **`LICENSES/`:** keep `Apache-2.0.txt` and `CC-BY-4.0.txt`, since the template's material is still under them. Add the project's license text, unmodified, with `reuse download <SPDX-ID>` if REUSE is kept. A proprietary project adds a `LicenseRef-Proprietary.txt` stating its terms instead. Offer this as a starting point, and say it's a common notice, not legal advice:
   ```
   Copyright <year> <holder>. All rights reserved.

   This software and its documentation are proprietary and confidential.
   No part of them may be copied, modified, distributed, or used, in whole
   or in part, without the prior written permission of the copyright holder.

   Files marked as licensed under other terms, including material from
   ymir-project-template under the Apache License 2.0 or CC BY 4.0, are
   excluded and remain under those terms.
   ```
2. **`LICENSE`:** replace it with an exact copy of the project's main license text, so the repo host detects it.
3. **`NOTICE`:** replace it with:
   ```
   {{PROJECT_NAME}}
   Copyright <year> <holder>

   This project was started from ymir-project-template
   (https://github.com/tyler-w-medlin/ymir-project-template),
   Copyright 2026 Tyler Medlin, licensed under the Apache License 2.0
   (code and configuration) and CC BY 4.0 (documentation).
   Files taken from it have been adapted for this project.
   ```
4. **`REUSE.toml`**, if REUSE is kept:
   - Fill in *The project's own files* with a catch-all annotation: `path = "**"`, `precedence = "closest"`, and the project's copyright and license. Replace that section's comment with one naming DD-04.
   - In the template's annotations, make `SPDX-FileCopyrightText` a list with the template's line and the project's line. Leave the template's licenses alone. If the two lines would be identical (the project's holder is the template's author, in the same year), leave the single line.
5. **If REUSE is dropped:** delete `REUSE.toml`, the `lint:license` task and its call in `lint`, and `reuse` from `Brewfile`, and remove the REUSE rules from [Development § Licensing](docs/development.md#licensing). Keep `LICENSES/`, `NOTICE`, and the SPDX headers already in template files: Apache 2.0 §4 requires keeping those notices.
6. **Record it** as DD-04, with `prompts/adr.md`: the project's license, the holder, and whether REUSE is kept. Ask why the rejected licenses lost; don't supply the reason. Its outcome's home is the last bullet of [Development § Licensing](docs/development.md#licensing): add the license by name and SPDX identifier, so new files' headers can copy it.

## 4. Work tracking

DD-03 requires a ticket tracker unless the developer explicitly opts out. Ask:

> Do you already have a ticketing system you want to use for this project?

### If they have one

Collect, and confirm back:

| Ask | Recorded as |
|---|---|
| Which tool | `{{TRACKER_NAME}}` |
| How the agent reaches it: an MCP server (its name), a CLI, or not at all | `{{TRACKER_ACCESS}}` |
| The workspace, organisation, or board: its name and id | `{{TRACKER_WORKSPACE}}` |
| The projects for this repo: each key, and what area of the repo it covers | `{{TRACKER_PROJECTS}}` |
| How a ticket's slug is written, e.g. `APP-12` | `{{TRACKER_SLUG_FORMAT}}` in `docs/work-tracking.md` |
| Its statuses or columns, in order, and what each means | `{{TRACKER_STATUSES}}` in `docs/work-tracking.md`, as a table |
| Whether tickets have comments | If not, the body-section handoff in [Work Tracking § Handoffs](docs/work-tracking.md#handoffs) applies |

If the agent can reach the tracker, verify the workspace and projects by reading them. If the projects don't exist yet, offer to create them.

Unless their tracker is Backlog.md, delete [Work Tracking § Backlog.md](docs/work-tracking.md#backlogmd), and the sentence in *Handoffs* that links to it.

### If they don't have one

Explain that DD-03 recommends a local tracker. Summarise the options from DD-03's *Options considered*, then recommend its default: **Backlog.md**. It needs no server, keeps tickets as Markdown in the repo under `backlog/`, and can be read by any agent, with or without its MCP server. If they agree:

1. **Install:** uncomment `brew "backlog-md"` in `Brewfile`, and in `setup.sh` replace the tracker section's `ok` line with its commented Backlog.md block.
2. **Initialise:** have the developer run `./setup.sh`, then `backlog init "{{PROJECT_NAME}}"`, answering:
   - files in `backlog/` and config in `backlog/config.yml` (the defaults);
   - the default task prefix, so slugs are `TASK-N`;
   - **skip AI integration**. Its agent instructions would duplicate and contradict `docs/work-tracking.md`, and the MCP server is set up in the developer's editor instead (item 6);
   - no advanced settings.
3. **Check the config:** read `backlog/config.yml` and confirm the task prefix and statuses. Offer a starting set of labels in its `labels:` list, such as `decision`, `tooling`, and `docs`, and add area labels once code exists. Milestones aren't in the config: suggest a few phases, and have the developer create them with `backlog milestone add "<name>"`, then `backlog milestone list`. Record the labels and milestones agreed as bullets in [Work Tracking § Tickets](docs/work-tracking.md#tickets).
4. **Record it** in the `AGENTS.md` table:

   | | |
   |---|---|
   | **Tracker** | Backlog.md (local, in `backlog/`) |
   | **Access** | The `backlog` CLI, or its MCP server (`backlog mcp start`). Tickets are read freely, and changed only through the CLI or MCP ([Work Tracking § Backlog.md](docs/work-tracking.md#backlogmd)). |
   | **Workspace** | This repo (`backlog/config.yml`) |
   | **Projects** | One, `TASK`, covering the whole repo. |

   In `docs/work-tracking.md`, `{{TRACKER_SLUG_FORMAT}}` is `TASK-N`, e.g. `TASK-12`, and `{{TRACKER_STATUSES}}` is a table of the configured statuses. For the defaults:

   | Status | Means |
   |---|---|
   | To Do | Written and ready to pick up. Its scope is the description. |
   | In Progress | Being worked on. A multi-session ticket keeps its latest handoff in its Implementation Notes. |
   | Done | Built, `task lint` and `task test` pass, and the docs are updated ([Backlog.md § Sections in Backlog.md's fields](#sections-in-backlogmds-fields)). |

   Keep [Work Tracking § Backlog.md](docs/work-tracking.md#backlogmd), and delete its `template:` comment.
5. **REUSE:** if REUSE is kept, the project's catch-all annotation covers `backlog/`.
6. **MCP, optional:** offer to add the server to the developer's agent or editor config: command `backlog`, args `mcp start`, and `BACKLOG_CWD` set to the repo's absolute path. Don't add Backlog.md's workflow instructions to `AGENTS.md`: Work Tracking § Backlog.md already says how its guide relates to the house format.

If they prefer another option from DD-03, set that one up instead, record it the same way, and delete [Work Tracking § Backlog.md](docs/work-tracking.md#backlogmd) and the sentence in *Handoffs* that links to it.

### If they opt out

Only an explicit "no tracker" counts as opting out. In `AGENTS.md`, record `None (opted out, {{BOOTSTRAP_DATE}})` for the tracker and `—` for the other rows. In `docs/work-tracking.md`, replace the *Tickets*, *Statuses*, *Changing a ticket*, *Handoffs*, and *Backlog.md* sections with one line: "No tracker: see [Without a tracker](#without-a-tracker) (DD-03 decision 4)." Keep *Writing a ticket* and *Without a tracker*.

## 5. Vision and glossary

Interview the developer for `docs/vision.md`, one section at a time: the problem, who it's for, goals, non-goals, and what success looks like. Write it in their words, tightened. Mark anything they're unsure of as an open question in the text, not a guess.

As each answer comes in, check it against the sections already written and any starter document, and raise a conflict as soon as you see one. For example, a feature that a non-goal rules out, or a rule that breaks an earlier goal. Settle it with the developer before writing the section.

Add the first terms that came up to `docs/glossary.md`. When the developer uses two words for one concept, or a word the vision contradicts (an "owner" in a design that has none), ask them to pick one term, and record the other under *Not to be confused with*.

## 6. Seed the open decisions

Add Open rows to `decisions/README.md`, numbered from DD-05:

- **Always:** the foundation decisions in [Development § The foundation gate](docs/development.md#the-foundation-gate).
- **Where they apply**, judged from the vision and confirmed with the developer:
  - Backend: none, managed, or self-hosted
  - Persistence and sync
  - Identity and auth
  - Secrets handling
  - Observability
  - Privacy and data retention
  - Repo visibility

If there's a tracker, offer to create a decision ticket per open decision, in the shape given in `prompts/open-question.md`, and make that ticket the row's owner. With a CLI tracker the agent can't run, give the developer one command per ticket, in dependency order, so ticket numbers and dependencies line up. Otherwise the owner is `—`.

## 7. Remove the template scaffolding

1. In `README.md`, delete everything from `<!-- template:start -->` to `<!-- template:end -->`, inclusive.
2. In `AGENTS.md`, delete the blockquote that mentions `BOOTSTRAP.md`.
3. Delete `CONTRIBUTING.md`, which is about contributing to ymir-project-template, not to this project, and remove it from `REUSE.toml`. If the developer wants contribution guidelines, write the project's own.
4. If the developer brought a starter document, and everything in it is now in the vision, the glossary, or tickets, offer to delete it. Keeping it leaves a second, stale copy of the vision (DD-01). Move any lead worth keeping, such as an option already ruled out, into the *Context* of the decision ticket it belongs to first.
5. Search, ignoring case, for `template:` and `bootstrap`, and resolve each comment or line still left, such as those in `Brewfile` and `setup.sh`. Once this file is gone, only Decided ADRs should mention bootstrap.
6. Delete this file, and remove it from `REUSE.toml`.

## 8. Hand over

Tell the developer:

- the license recorded, the tracker recorded, and the open decisions seeded;
- to run `./setup.sh`, which creates the agent symlinks if they're missing, then `task lint`, then make the first commit;
- that the next step is talking through the idea, with `prompts/capture.md` whenever something is settled.

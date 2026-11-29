# Bootstrap

One-time steps that turn this template into a new project. An agent follows them with the developer. The last step deletes this file.

Work through the steps in order. Ask one group of questions at a time, and show the developer each change before making it.

## 1. Confirm

Tell the developer the repo hasn't been bootstrapped yet, and confirm they want to do it now. If they don't, stop. Every other instruction in `AGENTS.md` still applies.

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

1. **`LICENSES/`:** keep `Apache-2.0.txt` and `CC-BY-4.0.txt`, since the template's material is still under them. Add the project's license text, unmodified, with `reuse download <SPDX-ID>` if REUSE is kept. A proprietary project adds a `LicenseRef-Proprietary.txt` stating its terms instead.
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
   - Fill in *The project's own files* with a catch-all annotation: `path = "**"`, `precedence = "closest"`, and the project's copyright and license.
   - In the template's annotations, make `SPDX-FileCopyrightText` a list with the template's line and the project's line. Leave the template's licenses alone.
5. **If REUSE is dropped:** delete `REUSE.toml`, the `lint:license` task and its call in `lint`, and `reuse` from `Brewfile`, and remove the REUSE rules from [Development § Licensing](docs/development.md#licensing). Keep `LICENSES/`, `NOTICE`, and the SPDX headers already in template files: Apache 2.0 §4 requires keeping those notices.
6. **Record it** as DD-04, with `prompts/adr.md`: the project's license, the holder, and whether REUSE is kept.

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

### If they don't have one

Explain that DD-03 recommends a local tracker. Summarise the options from DD-03's *Options considered*, then recommend its default: **Backlog.md**. It needs no server, keeps tickets as Markdown in the repo under `backlog/`, and can be read by any agent, with or without its MCP server. If they agree:

1. Uncomment the tracker line in `Brewfile`.
2. Add its step to `setup.sh` (the tracker section has the placeholder).
3. Have the developer run `./setup.sh`, then initialise the tracker in the repo, following its documentation.
4. Record it in the `AGENTS.md` table, and fill in `{{TRACKER_SLUG_FORMAT}}` and `{{TRACKER_STATUSES}}` in `docs/work-tracking.md` from the tracker's configuration.
5. If REUSE is kept, make sure the tracker's files are covered. The project's catch-all annotation covers them.

If they prefer another option from DD-03, set that one up instead, and record it the same way.

### If they opt out

Only an explicit "no tracker" counts as opting out. In `AGENTS.md`, record `None (opted out, {{BOOTSTRAP_DATE}})` for the tracker and `—` for the other rows. In `docs/work-tracking.md`, replace the *Tickets*, *Statuses*, *Changing a ticket*, and *Handoffs* sections with one line: "No tracker: see [Without a tracker](#without-a-tracker) (DD-03 decision 4)." Keep *Writing a ticket* and *Without a tracker*.

## 5. Vision and glossary

Interview the developer for `docs/vision.md`, one section at a time: the problem, who it's for, goals, non-goals, and what success looks like. Write it in their words, tightened. Mark anything they're unsure of as an open question in the text, not a guess.

Add the first terms that came up to `docs/glossary.md`.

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

If there's a tracker, offer to create a ticket per open decision using the template in [Work Tracking § Writing a ticket](docs/work-tracking.md#writing-a-ticket), and make that ticket the row's owner. Otherwise the owner is `—`.

## 7. Remove the template scaffolding

1. In `README.md`, delete everything from `<!-- template:start -->` to `<!-- template:end -->`, inclusive.
2. In `AGENTS.md`, delete the blockquote that mentions `BOOTSTRAP.md`.
3. Delete this file, and remove it from `REUSE.toml`.

## 8. Hand over

Tell the developer:

- the license recorded, the tracker recorded, and the open decisions seeded;
- to run `./setup.sh`, which creates the agent symlinks if they're missing, then `task lint`, then make the first commit;
- that the next step is talking through the idea, with `prompts/capture.md` whenever something is settled.

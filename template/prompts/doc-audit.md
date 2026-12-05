# Audit the docs

Find documentation that has drifted from DD-01. Report the findings, and fix only what the developer approves.

Check each of these, and list findings by file:

1. **Copies.** A rule, reason, or exception stated in more than one place. The ADR, the one `docs/` section, or the file's doc comment is the home, and every other place should be a citation. `AGENTS.md` lines longer than two sentences are usually copies.
2. **The index.** Every `DD-NN-*.md` file has a row, and every row has a file or is Open. Every row marked `Documented: Yes` has its outcome in `docs/` or a doc comment. Every Open row has an owner ticket, or `—` with no tracker.
3. **Stale *Planned* markers.** A section marked *Planned* that the code now implements, or an unmarked section describing something that doesn't exist.
4. **History and plans.** Docs or comments that say what used to be, what changed, or "for now", or that name phases or tickets outside a `TODO(XXX-N)`.
5. **`TODO`s.** Every `TODO` names a ticket, and that ticket is still open.
6. **Links.** Relative links point at files that exist, and `#anchors` match a heading.
7. **`AGENTS.md`.** Repo Structure, Tech Stack, Required Reading, and Commands match the repo as it is.
8. **Glossary.** Terms used with a different meaning, or synonyms used in place of a glossary term.
9. **`setup.sh` and `Brewfile`.** Every tool that `Taskfile.yaml` or the docs call for is installed by them.
10. **Licensing.** Every file is covered by an SPDX header or a `REUSE.toml` annotation of the right license ([Development § Licensing](../docs/development.md#licensing)), and `NOTICE` and the template's copyright lines are intact. `task lint:license` finds what's missing, but not what's wrong.

Show the findings as a table: file, check, finding, proposed fix. Wait for the developer's go-ahead before editing.

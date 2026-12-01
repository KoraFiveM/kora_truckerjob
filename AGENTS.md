# kora_truckerjob agent guide

`kora_truckerjob` is a Kora freight job: players accept generated delivery contracts in a `kora_lib` NUI app opened via `kora_target`, haul a server-spawned trailer with a depot truck, earn XP and skill points, and buy trucks. Layout: `fxmanifest.lua`, `config.lua` (shared config and coordinates), `client/client.lua` (app, zones, prompts, blips, delivery watch), `server/server.lua` (contract board, vehicle spawning, payout and progression authority), `client/fft_hooks.lua` (optional test hooks), `server/kora_versioncheck.lua`, `.workspace/patchnotes.md` and `.workspace/CHANGELOG.md` (release notes), `.workspace/test/` (offline Lua tests), `.workspace/qa/` (kora_qa feature files), `html/images/` (NUI images) and `stream/` (map ymap).

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first for an overview of features, configuration, commands, exports, events and database usage. Layout: `.workspace/docs/index.md` (hub and documentation map), `.workspace/docs/installation.md` (install steps, dependencies, manifest), `.workspace/docs/how-to-use.md` (player walkthrough and job flow), `.workspace/docs/api/` (`index.md` plus `exports.md` for the client export, FFT hooks and used exports), and topic pages `contracts.md`, `progression.md`, `configuration.md`, `ui.md`, `events.md`, `database.md`, `testing.md`, `troubleshooting.md`. The resource has no commands, so there is no `commands.md`. Change the page that owns the topic instead of adding a duplicate.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).

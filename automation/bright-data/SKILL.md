---
name: bright-data
description: "Use when scraping via Bright Data platform API."
version: 1.0.0
author: community (clawhub, reviewed)
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [reviewed, community]
---



# Bright Data

Operate **Bright Data** through your OOMOL-connected account. This skill calls the `bright_data` connector with the [oo CLI](https://github.com/oomol-lab/oo-cli); OOMOL injects credentials server-side, so you never handle raw tokens.

## Running an action

Assume the user has already installed the oo CLI, signed in, and connected Bright Data. **Do not run `oo auth login` or open the connection URL proactively — just run the action.** Fall back to [First-time setup](#first-time-setup) only when a command actually fails with an auth or connection error.

**1. Inspect the contract** to get the authoritative input/output schema before building a payload:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

**2. Run the action** with a JSON payload that matches the input schema:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

- `--data` takes a JSON object string or `@path/to/file.json`; omit it to send `{}`.
- The response is `{ "data": ..., "meta": { "executionId": "..." } }`; the execution id lives under `meta.executionId`.

Each action is listed below with a one-line description; actions that change state carry a `[write]` or `[destructive]` tag. Before constructing `--data`, fetch the action's live schema with `oo connector schema` to get its authoritative input fields.

## Available actions

- `get_account_status` — Fetch the Bright Data account status for the connected API key and return account request capability metadata.
- `get_dataset_metadata` — Fetch Bright Data marketplace dataset field metadata for a dataset ID.
- `get_snapshot_metadata` — Fetch metadata for a Bright Data marketplace dataset snapshot.
- `get_snapshot_parts` — Fetch the number of delivery parts for a ready Bright Data marketplace dataset snapshot.
- `list_dataset_views` — List Bright Data dataset views available to the connected account.
- `list_datasets` — List Bright Data marketplace dataset IDs available to the connected account.

## Safety

- Untagged actions are reads (get / list / search) — safe to run directly.
- **Actions tagged `[write]` change Bright Data state — confirm the exact payload and effect with the user before running.**
- **Actions tagged `[destructive]` remove or overwrite data — always confirm the target and get explicit approval first.**

## Catatan
- Skill ini membutuhkan `oo` CLI yang sudah terinstall & login.
- Install CLI dilakukan manual oleh user (bukan dari skill ini).

## Resources

- Bright Data homepage: https://brightdata.com

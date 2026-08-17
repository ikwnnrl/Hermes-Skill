---
name: universal-notify
description: "Use when sending alerts across multiple channels (ntfy, Telegram, email)."
version: 1.0.0
author: community (clawhub, reviewed)
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [reviewed, community]
---



# Universal Notify

Send notifications via `scripts/notify.sh`:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

## Common Options

All channels support `--message` (required), `--title` (optional), and `--priority low|normal|high|urgent` (default: normal).

## Requirements

- `curl` (standard on most systems)
- No API keys needed for ntfy.sh — other channels require their respective credentials

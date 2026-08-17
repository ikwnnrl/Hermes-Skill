---
name: dataify-web-unlocker
description: "Use when fetching blocked web content via Dataify API."
version: 1.0.0
author: community (clawhub, reviewed)
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [reviewed, community]
---



# Dataify Web Unlocker

Use the bundled wrappers to call Dataify's Web Unlocker API with a stable parameter set across platforms.

Treat every request field as optional user input except for `url`. Confirm the target `url` with the user before making the request if it is not already explicit in the prompt. For every other field, keep the default value unless the user explicitly asks to override it.

## Workflow

1. Use `scripts/invoke-dataify-web-unlocker.py` on macOS/Linux or when cross-platform portability matters.
2. Use `scripts/invoke-dataify-web-unlocker.ps1` on Windows when PowerShell is the best fit.
3. Use a raw `curl` command only when the user explicitly asks for it.
4. Confirm the target `url` with the user if it was not clearly provided. Do not guess the URL.
5. Treat every other request field as optional. Override a field only when the user explicitly asked for a non-default value.
6. Let the script read `DATAIFY_API_TOKEN` from the environment.
7. If the token is missing, stop and tell the user to sign in at [Dataify Dashboard](https://dashboard.dataify.com?utm_source=skill) to obtain `DATAIFY_API_TOKEN`.
8. Return the API response body directly unless the user asks for extra post-processing.

## Set DATAIFY_API_TOKEN

Prefer a permanent environment-variable setup instead of setting the token only for the current terminal session.

Windows PowerShell, permanent for the current user:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Then reopen PowerShell. If the current session also needs the token immediately, run:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

macOS or Linux, permanent for bash:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

macOS or Linux, permanent for zsh:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

## Default request body

Use these defaults unless the user asks for different values. Only `url` must be collected before the real request is sent:

```json
{
  "url": "https://www.google.com",
  "type": "html",
  "js_render": "True",
  "block_resources": "",
  "clean_content": "",
  "country": "us",
  "headers": "",
  "cookies": "",
  "wait": "",
  "wait_for": "",
  "follow_redirect": "True",
  "isjson": "1"
}
```

## Preferred commands

Ask for the URL first if the user did not provide one. After that, the minimal call should pass only `url` and rely on defaults for everything else.

Cross-platform Python:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Windows PowerShell:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Common overrides in Python:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Common overrides in PowerShell:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Use `--dry-run` or `-DryRun` to preview the endpoint, authorization state, and JSON payload without making the network request:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

## Raw curl fallback

If the user explicitly wants the raw request, use `curl.exe` in PowerShell, not `curl`, to avoid the PowerShell alias ambiguity.

Before calling the API, check the token:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

Then send the request:

[contoh kode di SKILL.md asli — lihat dokumentasi terkait]

## Parameter notes

- `url` is the only field that should be treated as required input from the user.
- Ask the user to confirm `url` if it is missing or ambiguous.
- `headers` and `cookies` are passed through as strings exactly as provided by the caller.
- Keep boolean-like fields as strings such as `"True"` because that matches the supplied API format.
- Keep `isjson` as `"1"` unless the user explicitly requests a different response mode.
- Prefer minimal overrides. Do not invent custom headers, cookies, waits, render settings, or country overrides unless the user requested them.
- The Python wrapper uses only the standard library so it stays portable and does not require third-party packages.

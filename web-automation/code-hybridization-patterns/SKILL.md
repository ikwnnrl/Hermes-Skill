---
name: code-hybridization-patterns
description: "Use when combining Python and JS browser automation."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [hybrid, python, javascript, puppeteer, automation]
---

# Code Hybridization Patterns

Pola menggabungkan Python + JavaScript/browser (Puppeteer) dalam satu workflow automasi.

## Kapan Hybrid Diperlukan

- Session/cookie dari browser (Puppeteer) dipakai request Python (requests/httpx).
- Login browser (anti-bot) → ekstrak token → lanjut API calls via Python.
- Orchestrasi: Python sebagai kontrol utama, browser sebagai sub-proses.

## Pola Terverifikasi

1. **Browser menghasilkan sesi** (Puppeteer/Node):
   ```js
   // simpan cookies/token ke file JSON
   fs.writeFileSync('session.json', JSON.stringify(cookies))
   ```
2. **Python memakai sesi**:
   ```python
   import json, httpx
   sess = json.load(open('session.json'))
   r = httpx.get(url, cookies={c['name']: c['value'] for c in sess})
   ```
3. **Orchestrasi dari Python** — spawn Node/Puppeteer via subprocess, tunggu output, lanjut logika.
4. **Fallback** — jika browser gagal, Python coba request langsung (atau sebaliknya).

## Pitfall

- Cookies punya expiry & domain scope — jangan pakai di domain lain.
- Path eksekusi Node/Puppeteer beda antar OS (Windows vs Linux) — jangan hardcode.
- Sinkronisasi: tunggu browser selesai (exit code / file sentinel) sebelum Python baca output.

## Verifikasi

- [ ] Session dari browser bisa dipakai Python (request sukses)
- [ ] Fallback jalan jika salah satu sisi gagal
- [ ] Tidak ada race condition (browser vs reader)

## Related

- `google-oauth-authentication` / `google-oauth-automation` — sesi Google OAuth
- `puppeteer-browser-automation` — detail Puppeteer

---
name: x-twitter-automation
description: "Use when automating X/Twitter for your own account."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [twitter, x, automation, social-media]
---

# X / Twitter Automation

Automasi X/Twitter untuk akun sendiri (posting, like, timeline) — anti-bot ketat.

## Pola Terverifikasi

1. **Pilih cara:**
   - **Official API v2** (X API, ada biaya) — untuk tweet & metrics.
   - **Browser automation** — untuk UI actions.
2. **Sesi** — simpan cookies (X cepat invalidate sesi dari IP/device baru).
3. **Rate rendah** — tweet beberapa/hari, like/jeda, jangan aksi massal.
4. **Jeda acak** — 60-120 detik antar aksi.

## Pitfall

- X sangat sensitif pada otomasi — akun bisa kena "suspended" cepat.
- Sesi invalid dari IP baru — simpan & gunakan IP konsisten (`proxy-ip-rotation`).
- Rate limit API v2 ketat per tier — ketahui tier kamu.
- Challenge/verifikasi — handle manual, jangan retry agresif.

## Verifikasi

- [ ] Posting sukses tanpa suspension
- [ ] Sesi stabil (IP konsisten)
- [ ] Rate di bawah batas

## Related

- `instagram-automation` / `facebook-automation` — platform lain
- `proxy-ip-rotation` — IP konsisten
- `session-cookie-persistence` — simpan sesi

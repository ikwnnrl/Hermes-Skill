---
name: gmail-account-automation
description: "Use when managing Gmail/Google accounts programmatically."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [gmail, google, account, automation]
---

# Gmail / Google Account Automation

Automasi Gmail & akun Google — via API resmi (Gmail API) atau browser. ⚠️ Membuat akun massal sangat berisiko & sering diblokir.

## Cara yang AMAN (rekomendasi)

1. **Gmail API** (resmi, OAuth) — baca/kirim email, filter, label:
   - Pakai `google-workspace` skill / `gws` CLI untuk operasi email resmi.
2. **Workspace admin** — buat akun via Google Workspace admin API (resmi, jika domain sendiri).
3. **Satu akun per automasi** — jangan sharing akses antar workflow.

## Cara yang BERISIKO (hindari)

- Bulk create akun Gmail pribadi → verifikasi nomor, diblokir massal.
- Otomasi signup → Google punya deteksi sangat kuat.

## Pitfall

- Gmail API butuh OAuth scope & consent — simpan refresh token (`token-refresh-automation`).
- Rate limit Gmail API: ~250 quota unit/user/detik — throttle.
- Jangan pernah automasi "confirm it's you" / recovery — itu tanda bahaya.

## Verifikasi

- [ ] Gmail API terautentikasi (OAuth)
- [ ] Email terkirim/terbaca via API resmi
- [ ] Tidak ada akun yang kena flag/block

## Related

- `google-workspace` — Gmail/Drive via gws CLI
- `google-oauth-authentication` — OAuth login
- `email-otp-verification` — baca OTP

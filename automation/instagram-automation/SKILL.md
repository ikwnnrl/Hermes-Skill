---
name: instagram-automation
description: "Use when automating Instagram for your own account."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [instagram, automation, social-media]
---

# Instagram Automation

Automasi Instagram untuk akun sendiri (posting, DM, follow) — sangat ketat anti-bot, patuhi batas.

## Pola Terverifikasi

1. **Pilih cara:**
   - **Graph API** (resmi, butuh app review) — untuk posting & insight.
   - **Browser automation** (Playwright/Puppeteer) — untuk alur UI.
2. **Sesi** — simpan cookies/storage_state, login sekali.
3. **Rate sangat rendah** — batas harian ketat:
   - Follow/unfollow: maks ~30-50/hari (naik bertahap)
   - DM: maks ~20-30/hari
   - Posting: 1-3/hari
4. **Jeda acak** — 30-90 detik antar aksi, bervariasi (jangan seragam).

## Pitfall

- **Action blocks nyata** — Instagram blokir akun untuk aktivitas mencurigakan; recovery sulit.
- Jangan follow/unfollow massal — pola klasik diblokir.
- Jangan pakai akun utama untuk testing — coba di akun throwaway.
- 2FA wajib diaktifkan & handle via `totp-2fa-automation`.
- Challenge "Confirm it's you" — butuh intervensi manual; jangan brute-force.

## Verifikasi

- [ ] Aksi sukses tanpa action block
- [ ] Rate harian di bawah batas aman
- [ ] 2FA/challenge tertangani

## Related

- `x-twitter-automation` / `facebook-automation` — platform lain
- `totp-2fa-automation` — 2FA
- `browser-fingerprint-spoofing` — fingerprint

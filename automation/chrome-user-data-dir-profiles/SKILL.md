---
name: chrome-user-data-dir-profiles
description: "Use when running multiple Chrome profiles per account."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [chrome, profile, user-data-dir, multi-account]
---

# Chrome User Data Dir Profiles

Profile Chrome terpisah per akun via `user-data-dir` — dasar multi-akun yang sehat (tidak saling kontaminasi).

## Pola Terverifikasi

1. **Satu profile per akun:**
   ```js
   // Puppeteer
   const browser = await puppeteer.launch({
     userDataDir: './profiles/akun1',
     headless: false,
   });
   ```
2. **Pre-seed Preferences** untuk bypass dialog sign-in (lihat `google-oauth-authentication`):
   ```json
   { "signin": { "allowed": false } }
   ```
3. **Isolasi lengkap** — cookies, localStorage, cache per profile.
4. **Simpan di satu folder** (`./profiles/<nama-akun>`) — mudah backup & migrasi.

## Pitfall

- Jangan share `user-data-dir` antar proses sekaligus (Chrome lock) — satu profile = satu proses pada satu waktu.
- Profile pertama harus disiapkan (login manual sekali atau pre-seed).
- Jangan pakai default profile (`--user-data-dir=/tmp/...` random) — gunakan path stabil.
- Cleanup cache secara berkala — profile bisa membesar.

## Verifikasi

- [ ] Tiap akun login terpisah (tidak nyambung session)
- [ ] Profile bisa dipakai ulang (login persist)
- [ ] Tidak ada lock error saat run paralel

## Related

- `google-oauth-authentication` — pre-seed Preferences
- `session-cookie-persistence` — simpan sesi
- `multi-account-farming` — pengelolaan banyak akun

---
name: login-form-automation
description: "Use when automating generic username/password login forms."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [login, form, automation, puppeteer, credentials]
---

# Login Form Automation

Mengisi form login generik (username/password) secara otomatis — dasar semua automasi ber-akun.

## Pola Terverifikasi

1. **Tunggu selector stabil** (jangan langsung ketik):
   ```js
   await page.waitForSelector('input[name="username"]');
   await page.type('input[name="username"]', user);
   await page.type('input[type="password"]', pass);
   ```
   Prefer attribute selector (`name`, `id`) daripada class — lebih stabil.
2. **Submit & tunggu navigasi** — jangan langsung anggap sukses.
3. **Deteksi hasil** — cek salah satu: URL berubah, elemen dashboard muncul, atau error message login.
4. **Simpan sesi** setelah sukses → `session-cookie-persistence`.

## Pitfall

- Password jangan di-hardcode — dari env/keystore/input user.
- Selector bisa berubah versi — buat helper yang mencoba beberapa selector.
- Login gagal ≠ bug script — cek dulu: kredensial salah, CAPTCHA, atau IP diblokir.
- Jangan ketik terlalu cepat — beberapa form punya anti-bot kecepatan ketik.

## Verifikasi

- [ ] Login sukses (deteksi hasil, bukan asumsi)
- [ ] Error login terdeteksi & dilaporkan jelas
- [ ] Sesi tersimpan untuk run berikutnya

## Related

- `google-oauth-authentication` — OAuth spesifik
- `session-cookie-persistence` — simpan sesi
- `captcha-solving` / `cloudflare-turnstile` — jika kena challenge

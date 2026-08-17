---
name: email-otp-verification
description: "Use when reading OTP/verification codes from email."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [email, otp, verification, imap, automation]
---

# Email OTP Verification

Membaca kode OTP/verifikasi dari email (IMAP) untuk melengkapi login otomatis.

## Pola Terverifikasi

1. **Baca inbox via IMAP** (Python imaplib atau `himalaya` CLI):
   ```bash
   himalaya envelope list -f INBOX -s "kode verifikasi" | head -5
   ```
2. **Cari email terbaru** dari pengirim tertentu dalam N menit terakhir.
3. **Ekstrak kode** — regex pola umum: `\b\d{4,8}\b` atau "kode: XXXX".
4. **Input ke form** — lanjutkan alur login.
5. **Tandai sudah dibaca** (flagged) untuk menghindari baca ulang.

## Pitfall

- **Jangan baca semua email** — filter pengirim + waktu (5-10 menit) untuk hindari salah ambil.
- Kode bisa di gambar/HTML — fallback ke OCR jika perlu.
- IMAP rate-limit — jangan polling tiap detik; tunggu 5-15 detik antar cek.
- Email test/disposable (BotEmail.ai dll) — bedakan dari email asli.

## Verifikasi

- [ ] Email OTP ditemukan & kode terekstrak benar
- [ ] Tidak ada salah ambil (email lama/pengirim lain)
- [ ] Kode dipakai sebelum expire

## Related

- `login-form-automation` — alur login
- `totp-2fa-automation` — 2FA app-based
- `himalaya` — CLI email

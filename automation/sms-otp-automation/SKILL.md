---
name: sms-otp-automation
description: "Use when reading OTP codes from SMS messages."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [sms, otp, verification, automation]
---

# SMS OTP Automation

Membaca kode OTP dari SMS (via gateway SMS / modem / API SMS provider).

## Pola Terverifikasi

1. **Sumber SMS** — pilih salah satu:
   - API SMS provider (Twilio, Nexmo, dll) — endpoint `GET /messages` filter by nomor
   - Modem/GSM (gammu) — `gammu getallsms`
   - Android device (via ADB/SMS forwarder)
2. **Polling cerdas** — cek tiap 10-30 detik (bukan tiap detik), filter pengirim + waktu.
3. **Ekstrak kode** — regex `\b\d{4,8}\b` dari body.
4. **Input ke form** — lanjutkan alur login.
5. **Tandai sudah diproses** — jangan baca ulang SMS yang sama.

## Pitfall

- Nomor pengirim bisa spoof — jangan andalkan saja; cek body pattern juga.
- SMS bisa telat 1-3 menit — timeout tunggu harus realistis (2-5 menit).
- Biaya per SMS — hindari polling yang bikin kirim ulang.
- Jangan simpan body SMS penuh di log (PII).

## Verifikasi

- [ ] SMS OTP terbaca & kode terekstrak
- [ ] Tidak ada proses ulang SMS yang sama
- [ ] Timeout handling wajar (2-5 menit)

## Related

- `email-otp-verification` — OTP via email
- `totp-2fa-automation` — OTP app-based
- `login-form-automation` — alur login

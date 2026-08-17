---
name: totp-2fa-automation
description: "Use when automating TOTP/2FA code entry during login."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [totp, 2fa, otp, authentication, automation]
---

# TOTP / 2FA Automation

Menghasilkan & memasukkan kode TOTP (Google Authenticator-style) otomatis saat login.

## Pola Terverifikasi

1. **Generate TOTP dari secret** (Python):
   ```python
   import pyotp
   totp = pyotp.TOTP("BASE32_SECRET")
   code = totp.now()   # 6 digit, valid ~30 detik
   ```
   (Node: `otplib` — `const { authenticator } = require('otplib')`)
2. **Input ke form 2FA** — type code, submit.
3. **Timing** — jangan generate terlalu awal; kode expire ~30 detik. Generate dekat waktu submit.
4. **Simpan secret dengan aman** — env/keystore, BUKAN di code/git.

## Pitfall

- **Kode expired** → jika gagal, generate ulang (jangan retry kode lama).
- Clock drift server vs lokal bisa bikin TOTP gagal — cek `time.time()` sinkron.
- Secret = sangat sensitif — jangan pernah tampilkan/log.
- Beberapa akun = beberapa secret — map dengan jelas per akun.

## Verifikasi

- [ ] Kode TOTP valid (login 2FA sukses)
- [ ] Retry dengan kode baru jika expired
- [ ] Secret tersimpan aman (tidak di git/log)

## Related

- `login-form-automation` — form login dasar
- `email-otp-verification` — OTP via email
- `sms-otp-automation` — OTP via SMS

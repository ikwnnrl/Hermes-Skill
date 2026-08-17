---
name: error-detection-recovery
description: "Use when automation needs to detect and recover from errors."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [error, detection, recovery, resilience, automation]
---

# Error Detection & Recovery

Mendeteksi state error saat automasi (block page, 401, rate-limit, captcha) dan pulih otomatis.

## Deteksi State Error

| State | Tanda | Recovery |
|---|---|---|
| Session expired | 401 / redirect ke login | Re-login (lihat login skill) |
| Block page | Halaman "not secure"/challenge | Ganti IP / cek fingerprint |
| Rate-limit | 429 / Retry-After | Tunggu + backoff |
| CAPTCHA/challenge | Turnstile/reCAPTCHA muncul | Solver atau manual |
| Timeout | Request hang | Retry backoff |

## Pola Terverifikasi

1. **Cek setelah setiap langkah penting** — URL, elemen kunci, status code.
2. **Klasifikasikan** — transient (retry) vs permanent (recovery berbeda) vs fatal (alert manusia).
3. **Recovery berjenjang:**
   ```
   error → retry (3x, backoff) → refresh session → ganti IP → alert
   ```
4. **Alert** — kirim notifikasi (Telegram/log) sebelum menyerah; jangan diam.
5. **State machine** — simpan state saat ini agar resume dari titik gagal.

## Pitfall

- Jangan recovery membuta (retry tanpa diagnosa) — bisa memperparah (contoh: re-login berulang).
- Block page vs error jaringan — bedakan (block = HTTP 200 dengan konten challenge).
- Recovery yang salah bisa bikin akun kena flag — mis. login ulang terlalu sering.
- Selalu ada eskalasi manusia untuk error fatal.

## Verifikasi

- [ ] Error transient → recovery sukses tanpa intervensi
- [ ] Error permanent → alert terkirim
- [ ] Tidak ada recovery loop (retry berlebihan)

## Related

- `retry-backoff-patterns` — retry transient
- `rate-limit-handling` — 429
- `automation-logging-monitoring` — log & alert

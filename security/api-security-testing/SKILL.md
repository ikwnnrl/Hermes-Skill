---
name: api-security-testing
description: "Use when testing API security (auth, IDOR, params)."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [api, security, testing, idor, auth]
---

# API Security Testing

Testing keamanan API: auth bypass, IDOR, parameter tampering, rate-limit abuse. **Hanya untuk API berizin (punya sendiri / bug bounty).**

## Alur Terverifikasi

1. **Petakan API** — endpoint, method, auth (Bearer/JWT/key), parameter (dari docs/swagger/JS).
2. **Test auth & authorization:**
   - Tanpa token → apa responsnya? (401 diharapkan)
   - Token user A → akses resource user B? (**IDOR test**)
   - JWT: cek signature validation, `alg=none`, expired token
3. **Test parameter:**
   - Extra parameter (`?admin=true`, `?role=admin`)
   - Type confusion (`id=1` vs `id=1.5` vs `id[]=1`)
   - Mass assignment (kirim field tambahan di body)
4. **Test rate-limit** — percobaan brute/berulang: apakah di-limit?
5. **Laporan** — endpoint, request, respons, impact, PoC.

## Pitfall

- **Jangan eksploitasi berlebihan** — cukup buktikan akses, jangan download data massal.
- Rate-limit testing hati-hati — bisa ganggu layanan.
- IDOR = temuan serius; dokumentasikan impact dengan contoh minimal.
- Jangan test API pihak ketiga tanpa izin.

## Verifikasi

- [ ] Auth diuji (tanpa token, token beda user)
- [ ] IDOR terkonfirmasi dengan PoC minimal
- [ ] Parameter tampering dicoba
- [ ] Laporan lengkap

## Related

- `bulk-api-request-runner` — batch request untuk testing
- `web-vulnerability-scanning` — scan umum
- `rate-limit-handling` — pahami rate limit

---
name: rate-limit-handling
description: "Use when automation hits API rate limits."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [rate-limit, throttling, api, automation]
---

# Rate Limit Handling

Mengelola request agar tidak kena rate-limit API, dan menanganinya saat terjadi.

## Pola Terverifikasi

1. **Ketahui limit** — baca header `X-RateLimit-*` / docs API; simpan sebagai konstanta.
2. **Throttle preventif** — jaga request rate di bawah limit (sleep antar request):
   ```python
   import time
   time.sleep(interval)  # interval = 1 / (rate_per_second)
   ```
3. **Baca `Retry-After`** — saat 429, tunggu sesuai header (jangan tebak).
4. **Backoff** — kalau tetap 429, naikkan delay bertahap (`retry-backoff-patterns`).
5. **Queue + batch** — antri request, kirim dalam batch kecil.

## Pitfall

- Jangan retry langsung tanpa jeda — memperparah.
- Limit beda per endpoint (per-user vs per-IP) — catat per konteks.
- `Retry-After` bisa detik atau timestamp — parse dengan benar.
- Rate-limit ≠ block permanen; bedakan (429 vs 403) — penanganan beda.

## Verifikasi

- [ ] Tidak kena 429 dalam operasi normal
- [ ] 429 → tunggu Retry-After → lanjut sukses
- [ ] Log rate limit events untuk tuning

## Related

- `retry-backoff-patterns` — backoff saat gagal
- `proxy-ip-rotation` — block karena IP
- `bulk-api-request-runner` — batch request

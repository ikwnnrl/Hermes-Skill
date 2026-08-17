---
name: bulk-api-request-runner
description: "Use when sending many API requests with throttling."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, api, request, throttle, batch]
---

# Bulk API Request Runner

Kirim banyak request API (dari daftar payload) dengan throttle, retry, dan hasil ke CSV.

## Pola Terverifikasi

```python
import httpx, time, csv

def run_batch(requests, interval=1.0):
    results = []
    with httpx.Client() as client:
        for req in requests:
            try:
                r = client.request(req["method"], req["url"], **req.get("kwargs", {}))
                results.append({"url": req["url"], "status": r.status_code, "ok": r.is_success})
            except Exception as e:
                results.append({"url": req["url"], "status": "ERR", "ok": False, "error": str(e)})
            time.sleep(interval)   # throttle
    return results
```

## Aturan

1. **Sumber request** — CSV/JSON (method, url, body, params).
2. **Throttle** — interval antar request (baca limit API dulu).
3. **Retry** — transient error retry dengan backoff (`retry-backoff-patterns`).
4. **Hasil ke CSV** — url, status, ok, error, duration.
5. **Ringkasan** — total, sukses, gagal.

## Pitfall

- Jangan hammer — throttle wajib (rate-limit & block).
- Body request besar — jangan simpan response penuh di log (redact).
- 4xx vs 5xx — 4xx jangan retry (permanent), 5xx retry.
- Auth token — pastikan valid & refresh (`token-refresh-automation`).

## Verifikasi

- [ ] Semua request tereksekusi (atau tercatat gagal)
- [ ] Hasil di CSV lengkap
- [ ] Tidak kena rate-limit
- [ ] Ringkasan sukses/gagal jelas

## Related

- `rate-limit-handling` — throttle
- `retry-backoff-patterns` — retry
- `bulk-data-processing` — proses hasil CSV

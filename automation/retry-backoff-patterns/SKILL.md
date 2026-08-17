---
name: retry-backoff-patterns
description: "Use when automation needs retry with exponential backoff."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [retry, backoff, timeout, resilience]
---

# Retry & Backoff Patterns

Pola retry dengan exponential backoff + jitter untuk automasi yang kena timeout/5xx/429.

## Pola Terverifikasi

```python
import time, random

def retry_with_backoff(fn, max_retries=3, base_delay=1, max_delay=30):
    for attempt in range(max_retries):
        try:
            return fn()
        except (TimeoutError, ConnectionError) as e:
            if attempt == max_retries - 1:
                raise
            delay = min(base_delay * (2 ** attempt), max_delay)
            delay += random.uniform(0, delay * 0.3)   # jitter
            time.sleep(delay)
```

## Aturan

1. **Retry hanya error transient** — timeout, 5xx, 429, koneksi. JANGAN retry 4xx (400/401/403 = permanent).
2. **Exponential backoff** — 1s → 2s → 4s → 8s (cap 30-60s).
3. **Jitter** — acak sedikit agar tidak sinkron dengan request lain.
4. **Max retries kecil** — 3-5 sudah cukup; infinite retry = zombie process.
5. **Idempotensi** — retry aman HANYA jika operasi idempoten (GET, atau POST dengan idempotency key).

## Pitfall

- Retry POST non-idempoten = duplikasi (double-charge, double-insert) — pakai idempotency key.
- Jangan retry tanpa jeda — memperparah rate-limit.
- Log setiap retry (attempt, delay, error) untuk diagnosa.
- Timeout sendiri harus lebih pendek dari backoff antar retry.

## Verifikasi

- [ ] Retry transient sukses (timeout/5xx/429)
- [ ] 4xx tidak di-retry
- [ ] Operasi idempoten (tidak ada duplikasi)
- [ ] Log retry tersedia

## Related

- `rate-limit-handling` — 429 handling
- `error-detection-recovery` — recovery otomatis
- `bulk-api-request-runner` — batch dengan retry

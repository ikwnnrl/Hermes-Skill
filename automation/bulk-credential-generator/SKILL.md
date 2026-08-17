---
name: bulk-credential-generator
description: "Use when generating many credentials/keys consistently."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, credentials, generator, keys]
---

# Bulk Credential Generator

Generate banyak kredensial/kunci (API key, token, username-password) dengan format konsisten.

## Pola Terverifikasi

```python
import secrets, string

def gen_key(prefix="sk-", length=32):
    alphabet = string.ascii_letters + string.digits
    return prefix + "".join(secrets.choice(alphabet) for _ in range(length))

# batch dari daftar user
for user in users:
    print(user, gen_key())
```

## Aturan

1. **Gunakan `secrets`/`crypto`** — JANGAN `random` (tidak aman untuk kredensial).
2. **Format konsisten** — prefix, panjang, charset seragam (mis. `sk-` + 32 char).
3. **Unik & validasi** — cek duplikat sebelum simpan.
4. **Simpan aman** — hash untuk verifikasi, plaintext hanya sekali tampil (atau ke storage aman).
5. **CSV output** — user, key, created_at untuk import ke sistem lain.

## Pitfall

- `random` module = predictable — wajib `secrets`/`os.urandom`.
- Jangan log kredensial plaintext (redact di log).
- Key prefix bisa jadi pola yang di-scrape — gunakan prefix yang tidak mudah ditebak.
- Simpan hash (sha256) untuk lookup, bukan plaintext.

## Verifikasi

- [ ] Semua key unik
- [ ] Format konsisten (prefix + panjang)
- [ ] Tidak ada key di log
- [ ] Output CSV valid untuk import

## Related

- `bulk-api-key-creation` — konteks API key
- `bulk-data-processing` — batch CSV
- `bulk-database-import` — import ke DB

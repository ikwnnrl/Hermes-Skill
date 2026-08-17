---
name: bulk-database-import
description: "Use when importing many records into a database."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, database, import, sqlite, postgres]
---

# Bulk Database Import

Import banyak record dari CSV/JSON ke SQLite/PostgreSQL dengan aman (batch insert, upsert, dedup).

## Pola Terverifikasi

1. **Backup dulu** — copy DB sebelum import (paling penting!):
   ```bash
   cp data.db data.db.bak-$(date +%F)
   ```
2. **Batch insert** — jangan insert satu-satu (lambat):
   ```python
   import sqlite3
   conn = sqlite3.connect("data.db")
   conn.executemany("INSERT INTO users (id, name) VALUES (?, ?)", rows)
   conn.commit()
   ```
3. **Upsert** — `INSERT ... ON CONFLICT(id) DO UPDATE` untuk idempoten.
4. **Dedup** — cek duplikat sebelum/ketika insert (key unik).
5. **Transaksi** — satu transaksi per batch; rollback jika error.

## Pitfall

- **Backup WAJIB** — import salah = data hilang; jangan pernah skip.
- Foreign key / constraint — cek dependensi sebelum import (urutan tabel).
- Lock DB — jangan import saat service menulis (matikan/read-only dulu).
- Encoding & tipe data — tanggal/angka harus konsisten dengan skema.

## Verifikasi

- [ ] Backup ada sebelum import
- [ ] Jumlah record masuk = sumber (atau tercatat skip)
- [ ] Query sample benar
- [ ] Tidak ada constraint error yang dibiarkan

## Related

- `bulk-data-processing` — baca/bersihkan CSV
- `bulk-data-entry` — entry via form
- `bulk-credential-generator` — generate kredensial untuk di-import

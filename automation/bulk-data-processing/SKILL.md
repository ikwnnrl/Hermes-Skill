---
name: bulk-data-processing
description: "Use when batch-processing CSV/JSON data with chunking."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, data, csv, json, batch, chunking]
---

# Bulk Data Processing

Batch process data (CSV/JSON/Excel) dalam jumlah besar: chunking, progress, resume, dedup.

## Pola Terverifikasi

1. **Baca bertahap (chunking)** — jangan load semua ke memori:
   ```python
   import pandas as pd
   for chunk in pd.read_csv("big.csv", chunksize=5000):
       process(chunk)
   ```
2. **Progress + log** — simpan indeks terakhir; resume dari sana jika terputus.
3. **Dedup** — normalisasi & buang duplikat berdasarkan key (email, id, dsb).
4. **Validasi per baris** — skip baris invalid, catat ke file error (jangan hentikan seluruh batch).
5. **Output** — hasil + laporan ringkas (processed/skipped/failed).

## Pitfall

- Encoding (utf-8 vs cp1252) — tentukan sejak awal; jangan campur.
- Baris error jangan diabaikan diam-diam — tulis ke `errors.log` dengan nomor baris.
- Data besar: hindari list comprehension raksasa; pakai iterator/generator.
- Timezone/format tanggal konsisten — normalisasi sebelum proses.

## Verifikasi

- [ ] Semua baris terproses (jumlah cocok dengan input)
- [ ] Baris error tercatat lengkap (baris + alasan)
- [ ] Resume jalan setelah gagal di tengah
- [ ] Hasil valid (spot-check 5-10 record acak)

## Related

- `bulk-file-operations` — batch file
- `bulk-api-request-runner` — batch API calls
- `xlsx` / `excel-form-automation` — sumber data Excel

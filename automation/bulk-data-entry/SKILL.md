---
name: bulk-data-entry
description: "Use when entering many records into forms/databases."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, data-entry, form, database]
---

# Bulk Data Entry

Input banyak record dari spreadsheet/CSV ke form web atau database.

## Pola Terverifikasi

1. **Sumber** — CSV/Excel (`bulk-data-processing` untuk baca & bersihkan).
2. **Form web** — isi per record via browser (`login-form-automation` untuk login):
   ```js
   for (const row of rows) {
     await page.fill('input[name="nama"]', row.nama);
     await page.fill('input[name="email"]', row.email);
     await page.click('button[type="submit"]');
     await page.waitForSelector('.success');  // tunggu konfirmasi
   }
   ```
3. **Database langsung** — batch INSERT (`bulk-database-import`) lebih cepat & aman jika ada akses.
4. **Validasi per record** — skip invalid, catat ke error list.
5. **Verifikasi** — hitung record masuk vs sumber.

## Pitfall

- Form web lambat & rawan error — cek konfirmasi tiap submit, bukan asumsi.
- Jangan double-submit (klik 2x) — disable tombol atau tunggu.
- Data entry via UI lebih lambat dari DB insert — pilih DB jika memungkinkan.
- Kolom wajib tidak terisi → deteksi & catat, jangan hentikan semua.

## Verifikasi

- [ ] Semua record valid masuk
- [ ] Record invalid tercatat (baris + alasan)
- [ ] Tidak ada duplikasi (cek idempotensi)

## Related

- `bulk-data-processing` — baca/bersihkan data
- `bulk-database-import` — insert langsung ke DB
- `login-form-automation` — login form

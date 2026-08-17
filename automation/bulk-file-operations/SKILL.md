---
name: bulk-file-operations
description: "Use when renaming/converting/moving many files at once."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, files, rename, convert, batch]
---

# Bulk File Operations

Rename/convert/move/organize banyak file sekaligus dengan aman.

## Prinsip Wajib

1. **Dry-run dulu** — tampilkan preview perubahan TANPA eksekusi:
   ```python
   # python: list pasangan before -> after
   for f in files: print(f, "->", new_name(f))
   ```
2. **Backup/reversible** — jangan overwrite; simpan mapping (CSV/JSON) sebelum eksekusi.
3. **Chunking** — proses dalam batch kecil (100-500 file) dengan progress + log.

## Pola Terverifikasi

- **Rename massal** (pattern/glob):
  ```python
  import glob, os, re
  for f in glob.glob("images/*.jpg"):
      os.rename(f, re.sub(r"IMG_(\d+)", r"photo_\1", f))
  ```
- **Convert massal** (image/pdf/audio): loop + tool per jenis (PIL, pymupdf, ffmpeg).
- **Move/organize**: kelompokkan berdasar ekstensi/tanggal/pattern → subfolder.
- **Resume**: simpan state file yang sudah diproses; jika gagal di tengah, lanjut dari situ.

## Pitfall

- **Jangan rename langsung tanpa dry-run** — typo pattern = file hilang.
- Nama file bisa bentrok (case-insensitive di Windows!) — deteksi sebelum eksekusi.
- Path dengan spasi/unicode (mis. "Hermes User") — selalu quote, jangan hardcode.
- Log semua yang diproses ke file — audit & rollback.

## Verifikasi

- [ ] Dry-run menampilkan hasil yang benar
- [ ] Semua file terproses (jumlah cocok)
- [ ] Mapping tersimpan (bisa rollback)
- [ ] Tidak ada file yang hilang/overwrite

## Related

- `bulk-data-processing` — batch CSV/JSON
- `excel-form-automation` / `xlsx` — batch Excel

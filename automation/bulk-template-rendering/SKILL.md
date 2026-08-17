---
name: bulk-template-rendering
description: "Use when generating many files from a template."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, template, render, generation]
---

# Bulk Template Rendering

Generate banyak file (Excel/PDF/text/HTML) dari satu template + data terpisah (faktur, invoice, surat).

## Pola Terverifikasi

1. **Pisahkan template & data** — template berisi placeholder; data di CSV/JSON:
   ```
   Faktur No: {{no}} | Nama: {{nama}} | Total: {{total}}
   ```
2. **Render per record** — Python:
   ```python
   import csv
   from string import Template
   tpl = Template(open("invoice.txt").read())
   for row in csv.DictReader(open("data.csv")):
       out = tpl.substitute(row)
       open(f"out/{row['no']}.txt", "w").write(out)
   ```
3. **Excel/PDF** — untuk format dokumen, pakai openpyxl/reportlab dengan pola sama (baris per record).
4. **Penamaan konsisten** — `{no}.pdf`, `{nama}.xlsx`.
5. **Verifikasi sampel** — cek 3-5 hasil sebelum massal.

## Pitfall

- Placeholder hilang/tidak cocok → error atau output kosong — validasi data dulu.
- Escape karakter khusus (koma, kutip) di data.
- Jangan overwrite file existing — cek dulu.
- Template Excel dengan rumus — pastikan formula terhitung (openpyxl `data_only` vs formula).

## Verifikasi

- [ ] Sampel output benar (isi & format)
- [ ] Jumlah file = jumlah data
- [ ] Tidak ada placeholder tersisa ({{ }}) di output

## Related

- `excel-faktur-continuous-form` — faktur Excel
- `pdf` / `docx` — format output
- `bulk-data-processing` — baca data

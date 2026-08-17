---
name: bulk-qr-generation
description: "Use when generating many QR codes from a list."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, qr, generation, batch]
---

# Bulk QR Generation

Generate banyak QR code dari daftar (voucher, link, payment, inventory).

## Pola Terverifikasi

```python
import qrcode

def gen_qr(data, path):
    img = qrcode.make(data)
    img.save(path)

# batch dari CSV: id,url
import csv
for row in csv.DictReader(open("list.csv")):
    gen_qr(row["url"], f"qr/{row['id']}.png")
```

## Aturan

1. **Sumber data** — CSV/JSON (id + payload).
2. **Penamaan konsisten** — `qr_<id>.png` atau sesuai kebutuhan.
3. **Ukuran & format** — resolusi cukup untuk scan (min 256px), PNG default.
4. **Verifikasi** — sampel scan/test decode (pakai `pyzbar`/cv2) sebelum massal.
5. **Log** — daftar file yang berhasil/gagal.

## Pitfall

- Payload terlalu panjang = QR padat & susah discan — pertimbangkan short link.
- Jangan overwrite file existing tanpa cek.
- Karakter non-ASCII di payload — pastikan encoding benar.
- Test 1 dulu, baru batch semua.

## Verifikasi

- [ ] 5-10 sampel bisa di-decode/scan
- [ ] Nama file konsisten
- [ ] Jumlah file = jumlah data

## Related

- `bulk-file-operations` — batch file
- `bulk-data-processing` — baca data CSV
- `telegram-upi-qr-bot` / `stripe-ideal-qr` — QR payment

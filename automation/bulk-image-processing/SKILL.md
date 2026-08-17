---
name: bulk-image-processing
description: "Use when resizing/converting many images at once."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, image, resize, convert, batch]
---

# Bulk Image Processing

Resize/compress/convert banyak gambar sekaligus (PIL/Pillow, ImageMagick, ffmpeg).

## Pola Terverifikasi

```python
from PIL import Image
import glob, os

for f in glob.glob("photos/*.jpg"):
    img = Image.open(f)
    img.thumbnail((1920, 1080))          # resize proporsional
    img.save(f.replace(".jpg", "_web.jpg"), quality=85, optimize=True)
```

## Aturan

1. **Dry-run dulu** — tampilkan daftar file yang akan diproses.
2. **Jangan overwrite asli** — output ke folder/prefix baru.
3. **Preserve EXIF/metadata** jika perlu — PIL `exif=img.info.get('exif')`.
4. **Format sesuai tujuan** — web: JPEG/WebP q80-85; thumbnail: kecil; print: PNG/TIFF lossless.
5. **Paralel bijak** — proses paralel untuk banyak file, tapi batasi (jangan 100 thread).

## Pitfall

- Orientasi EXIF — gambar bisa miring setelah resize; apply `ImageOps.exif_transpose`.
- Transparansi PNG → JPEG = latar hitam — convert ke RGB dulu.
- Path dengan spasi/unicode — quote & jangan hardcode.
- Cek 2-3 hasil sebelum proses semua.

## Verifikasi

- [ ] Sampel hasil benar (ukuran, kualitas, orientasi)
- [ ] File asli tidak berubah
- [ ] Jumlah output = jumlah input

## Related

- `bulk-file-operations` — batch file umum
- `excel-form-automation` — gambar di Excel
- `ocr-and-documents` — OCR gambar

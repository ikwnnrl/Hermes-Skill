---
name: bulk-download-toolkit
description: "Use when downloading many files from a list of URLs."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, download, yt-dlp, curl, batch]
---

# Bulk Download Toolkit

Download banyak file dari daftar URL (yt-dlp untuk media, curl/wget untuk file) dengan retry & verifikasi.

## Pola Terverifikasi

1. **Media (video/audio)** — yt-dlp:
   ```bash
   yt-dlp -a urls.txt -o "%(title)s.%(ext)s" --retries 3 --continue
   ```
2. **File umum** — curl loop:
   ```bash
   while read url; do
     curl -L -o "$(basename $url)" --retry 3 --retry-delay 5 "$url"
   done < urls.txt
   ```
3. **Resume** — `-C -` (curl) / `--continue` (yt-dlp) untuk lanjut download terputus.
4. **Verifikasi** — cek ukuran file > 0, ekstensi benar, hash jika tersedia.
5. **Laporan** — sukses/gagal + retry.

## Pitfall

- Nama file bisa duplikat/aneh — sanitasi & tambah index jika perlu.
- Rate-limit server — throttle antar download (sleep 1-5 detik).
- Verifikasi: file 0 byte = gagal, bukan sukses.
- URL yang sama di daftar → skip (dedup dulu).
- Hormati ToS/robots — jangan scrap download massal yang dilarang.

## Verifikasi

- [ ] Semua file terunduh (atau tercatat gagal)
- [ ] Resume jalan (download terputus → lanjut)
- [ ] Tidak ada file 0 byte dianggap sukses

## Related

- `retry-backoff-patterns` — retry
- `bulk-file-operations` — proses file hasil download
- `youtube-content` — transkrip YouTube

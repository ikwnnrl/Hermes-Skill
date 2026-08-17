---
name: akamai-bmp-sensor
description: "Use when dealing with Akamai Bot Manager sensor data."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [akamai, bmp, sensor, anti-bot, security]
---

# Akamai BMP Sensor

Menangani halaman yang dilindungi Akamai Bot Manager (sensor data, challenge).

## Apa itu

- Akamai BMP = Bot Manager Protection. Halaman menyuntik script sensor yang mengumpulkan fingerprint browser, lalu mengirim `_abck` / `bm_sz` cookies.
- Jika fingerprint mencurigakan → challenge page / block.

## Strategi

1. **Evaluasi dulu** — apakah target benar-benar pakai BMP? Cek response header/cookie `_abck`, `bm_sz`.
2. **Browser realistis** — jalankan di browser sungguhan (bukan pure HTTP) agar sensor punya data nyata.
3. **Session persist** — simpan cookies (`_abck`, `bm_sz`) dan jangan ganti UA/IP di tengah session — konsistensi fingerprint penting.
4. **IP bersih** — datacenter IP mudah kena; residential/mobile IP jauh lebih baik.
5. **Rate-limit** — jangan hammer; sensor makin curiga makin sering request.

## Pitfall

- Jangan coba reverse-engineer sensor script dulu — mulai dari strategi browser+session+IP.
- Cookie `_abck` punya TTL & terikat ke fingerprint (UA, IP, header) — berubah salah satu = invalid.
- Jika diblokir padahal browser asli: kemungkinan reputasi IP, bukan konfigurasi.

## Verifikasi

- [ ] Halaman load tanpa challenge (status 200, bukan 403/block)
- [ ] Session bisa dipakai untuk request berikutnya
- [ ] Tidak ada rate-limit trigger

## Related

- `cli-vm-detection` — deteksi environment
- `javascript-deobfuscation` — analisis sensor script (jika perlu)

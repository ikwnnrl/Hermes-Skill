---
name: cli-vm-detection
description: "Use when browser automation is blocked by VM detection."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [detection, vm, headless, anti-bot, browser]
---

# CLI / VM Detection Bypass

Menangani automasi browser yang diblokir deteksi environment (VM, headless, bot).

## Fakta Terverifikasi (dari pengalaman nyata)

- **"Google not secure block"**: stealth plugin, incognito, dan --flags SEMUA gagal.
- **Minimal Puppeteer (tanpa stealth) = baseline** — inilah yang paling konsisten.
- Kalau tetap diblokir padahal sudah minimal → masalahnya **reputasi IP**, bukan konfigurasi browser.

## Langkah Diagnosa

1. **Cek baseline dulu** — jalankan Puppeteer polos (tanpa stealth). Jika jalan → jangan tambah plugin.
2. **Cek fingerprint umum:** `navigator.webdriver`, WebGL, UA, timezone, bahasa.
3. **Jika error "not secure"/block** — coba IP lain (VPN/proxy/residential) SEBELUM ubah konfigurasi.
4. **Jangan buang waktu** mengulang stealth/incognito/flags yang sudah terbukti gagal — catat sebagai pendekatan mati.

## Pitfall

- Stealth/incognito/flags yang sudah gagal jangan dicoba ulang (buang waktu).
- Deteksi yang tampak "browser" padahal IP jelek — selalu isolasi variabel IP vs konfigurasi.
- Sesi login penting (Google OAuth): lihat `google-oauth-authentication` — pre-seed Preferences, bukan TAB.

## Verifikasi

- [ ] Baseline minimal Puppeteer jalan
- [ ] Jika block: ganti IP → cek apakah lolos
- [ ] Catat pendekatan yang gagal di changelog skill ini

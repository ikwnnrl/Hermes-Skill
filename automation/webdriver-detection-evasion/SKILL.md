---
name: webdriver-detection-evasion
description: "Use when sites detect webdriver/headless browser signals."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [webdriver, detection, headless, evasion]
---

# Webdriver Detection Evasion

Mengurangi sinyal yang membuat situs mendeteksi browser otomatis (webdriver/headless) — untuk automasi workflow sendiri.

## Sinyal Umum yang Dicek Situs

- `navigator.webdriver` = true
- `window.chrome` hilang
- `navigator.plugins` kosong
- CDP (Chrome DevTools Protocol) terdeteksi
- Headless UA / viewport tidak realistis

## Pola Terverifikasi

1. **Baseline dulu** — jalankan browser minimal; lihat mana yang terdeteksi:
   ```js
   await page.evaluate(() => ({
     webdriver: navigator.webdriver,
     plugins: navigator.plugins.length,
     chrome: !!window.chrome,
   }));
   ```
2. **Override minimal yang perlu** — mis. hanya `navigator.webdriver`:
   ```js
   await page.addInitScript(() => {
     Object.defineProperty(navigator, 'webdriver', { get: () => undefined });
   });
   ```
3. **Pakai `--headless=new`** (Chrome baru) — jauh lebih sulit dibedakan dari headful.
4. **Jangan berlebihan** — override semua properti justru mencurigakan.

## Pitfall

- **Pengalaman nyata: stealth/incognito/flags sering GAGAL** — kalau sudah baseline minimal tetap block, masalahnya IP (lihat `proxy-ip-rotation`).
- Setiap situs beda — jangan copy-paste daftar override tanpa cek.
- Fingerprint harus konsisten antar run (`browser-fingerprint-spoofing`).

## Verifikasi

- [ ] `navigator.webdriver` tidak true
- [ ] Halaman target load normal
- [ ] Jika masih block → cek IP dulu

## Related

- `browser-fingerprint-spoofing` — fingerprint lengkap
- `cli-vm-detection` — deteksi VM/headless
- `proxy-ip-rotation` — block karena IP

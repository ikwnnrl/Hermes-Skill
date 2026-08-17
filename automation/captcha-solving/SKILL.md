---
name: captcha-solving
description: "Use when automation hits CAPTCHA challenges."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [captcha, recaptcha, automation, bypass, scraping]
---

# Captcha Solving

Menangani CAPTCHA yang muncul saat automasi (reCAPTCHA, hCaptcha, dsb).

## Strategi Berurutan (termurah dulu)

1. **Hindari** — kurangi frekuensi: rate-limit request, session stabil, IP bersih. CAPTCHA sering muncul karena pola mencurigakan, bukan karena tool.
2. **Headless off** — banyak CAPTCHA tidak muncul di browser bertampilan normal.
3. **Solusi otomatis** — 2captcha / Anti-Captcha API untuk reCAPTCHA/hCaptcha:
   ```bash
   # 2captcha: submit sitekey, poll result
   curl -d "key=API_KEY&method=userrecaptcha&googlekey=SITE_KEY&pageurl=URL&json=1" https://2captcha.com/in.php
   ```
4. **Manusia dalam loop** — untuk kasus langka, serahkan ke user (paste token / klik manual).

## Pitfall

- **Jangan ulangi pendekatan yang sudah gagal** — pengalaman nyata: stealth/incognito/flags tidak menyelesaikan block Google; masalahnya sering reputasi IP.
- CAPTCHA solver = biaya per solve; hitung dulu apakah layak vs rate-limit manual.
- Simpan sitekey & method di konfigurasi, jangan hardcode.

## Verifikasi

- [ ] CAPTCHA jarang muncul (rate-limit + IP bersih)
- [ ] Solver API merespons token valid
- [ ] Flow automasi lolos tanpa intervensi manual

## Related

- `cli-vm-detection` — deteksi environment vs IP
- `browser-automation` — umbrella automasi browser

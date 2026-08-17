---
name: cloudflare-turnstile
description: "Use when automation hits Cloudflare Turnstile challenges."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [cloudflare, turnstile, captcha, challenge, anti-bot]
---

# Cloudflare Turnstile Handling

Menangani challenge Cloudflare Turnstile yang muncul saat automasi (hanya untuk akun/workflow sendiri, bukan menyerang pihak lain).

## Apa itu Turnstile

- Turnstile = CAPTCHA invisible/interactive dari Cloudflare, menggantikan reCAPTCHA di banyak situs.
- Mode: `non-interactive` (otomatis, cek fingerprint), `interactive` (klik checkbox), `invisible` (tanpa UI).
- Sukses challenge → token `cf-turnstile-response` → divalidasi server-side.

## Strategi Berurutan (paling sehat dulu)

1. **Kurangi trigger** — Turnstile muncul karena pola mencurigakan: request terlalu cepat, fingerprint aneh, IP datacenter. Rate-limit + sesi stabil = jarang kena.
2. **Browser realistis** — jalankan di browser sungguhan dengan fingerprint konsisten (UA, viewport, timezone, bahasa jangan diubah di tengah sesi).
3. **IP bersih** — datacenter IP gampang dapat challenge; residential/mobile jauh lebih jarang.
4. **Solver API** — untuk kasus yang butuh interaksi: layanan solver Turnstile (2captcha/CapSolver dsb) — kirim sitekey + pageurl, terima token:
   ```bash
   # contoh CapSolver getTask
   curl -X POST https://api.capsolver.com/createTask \
     -d '{"task":{"type":"AntiTurnstileTaskProxyLess","websiteURL":"...","websiteKey":"SITEKEY"},"clientKey":"..."}'
   ```
5. **Manusia dalam loop** — terakhir; serahkan ke user untuk klik manual.

## Pitfall

- **Jangan brute-force/ulangi token** — Turnstile token sekali pakai & cepat expired.
- Cookie clearance (`cf_clearance`) terikat ke IP + fingerprint — ganti salah satu = token invalid.
- Solver = biaya; hitung dulu apakah rate-limit manual lebih murah.
- Jangan gunakan untuk menyerang layanan orang lain — skill ini untuk automasi workflow sendiri.

## Verifikasi

- [ ] Challenge jarang muncul (rate-limit + IP + fingerprint stabil)
- [ ] Token valid diterima server (status sukses)
- [ ] Sesi berlanjut tanpa re-challenge

## Related

- `captcha-solving` — CAPTCHA umum (reCAPTCHA/hCaptcha)
- `cli-vm-detection` — deteksi environment vs IP
- `akamai-bmp-sensor` — anti-bot Akamai
- `session-cookie-persistence` — simpan clearance cookie

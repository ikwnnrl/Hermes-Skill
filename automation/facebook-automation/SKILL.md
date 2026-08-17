---
name: facebook-automation
description: "Use when automating Facebook for your own account."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [facebook, automation, social-media]
---

# Facebook Automation

Automasi Facebook untuk akun sendiri (posting, group, page) — anti-bot paling ketat di antara platform sosial.

## Pola Terverifikasi

1. **Pilih cara:**
   - **Graph API** (resmi) — posting ke page/group, insight.
   - **Browser automation** — UI actions (risiko tinggi).
2. **Sesi** — simpan cookies; FB cepat flag login dari device/IP baru.
3. **Rate sangat rendah** — posting wajar (1-2/hari), jangan aksi massal di group.
4. **Page vs profile** — automasi page lebih aman daripada profile pribadi.

## Pitfall

- **FB paling agresif blokir** — akun bisa di-lock minta foto/verifikasi; recovery menyakitkan.
- Jangan pernah mass-join/mass-post group.
- Checkpoint "Confirm identity" — wajib manual, jangan automasi.
- Gunakan akun cadangan untuk testing, bukan akun utama.
- Browser fingerprint harus konsisten (`browser-fingerprint-spoofing`).

## Verifikasi

- [ ] Aksi sukses tanpa checkpoint/lock
- [ ] Rate harian wajar
- [ ] Akun utama aman (testing di akun cadangan)

## Related

- `instagram-automation` / `x-twitter-automation` — platform lain
- `browser-fingerprint-spoofing` — fingerprint konsisten
- `cli-vm-detection` — deteksi environment

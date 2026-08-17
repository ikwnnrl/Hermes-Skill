---
name: proxy-ip-rotation
description: "Use when automation gets blocked by IP reputation."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [proxy, ip, rotation, reputation, anti-block]
---

# Proxy & IP Rotation

Menangani blokir berbasis reputasi IP saat automasi (kasus nyata: "Google not secure block" — stealth/incognito/flags semua gagal, masalahnya IP).

## Fakta Terverifikasi

- **Blocked = IP rep, bukan konfigurasi browser.** Jika Puppeteer minimal sudah jalan tapi tetap kena block → ganti IP, bukan utak-atik flag.
- Datacenter IP (VPS/cloud) paling gampang kena; residential/mobile IP jauh lebih aman.
- Fingerprint (UA, cookies) juga terikat ke IP — ganti IP = sesi lama invalid.

## Alur Terverifikasi

1. **Diagnosa dulu** — coba IP sekarang dari browser minimal. Block? → lanjut langkah 2.
2. **Siapkan pool proxy** — daftar proxy (residential disarankan) + rotasi:
   ```bash
   # Puppeteer per-request/launch proxy
   --proxy-server=http://user:pass@host:port
   ```
3. **Rotasi strategis** — ganti IP saat: block terdeteksi, rate-limit, atau setelah N request (bukan tiap request).
4. **Verifikasi** — cek status setelah ganti IP; pastikan block hilang.
5. **Simpan statistik** — catat IP mana yang block/bersih untuk dipakai ulang.

## Pitfall

- Jangan rotasi tiap request — pola mencurigakan juga.
- Proxy yang sama untuk banyak akun = fingerprint silang (akun terhubung).
- Cek proxy health sebelum dipakai (dead proxy = request gagal membingungkan).
- Kasus "seperti browser asli tapi tetap block" → 90% IP, 10% fingerprint.

## Verifikasi

- [ ] Block hilang setelah ganti IP
- [ ] Rotasi tidak mengganggu sesi login (session terikat IP)
- [ ] Statistik IP tercatat

## Related

- `cli-vm-detection` — bedakan masalah IP vs environment
- `session-cookie-persistence` — sesi terikat IP
- `cloudflare-turnstile` — challenge anti-bot

---
name: bulk-message-sending
description: "Use when sending many messages/notifications to users."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bulk, message, notification, broadcast]
---

# Bulk Message Sending

Kirim pesan/notifikasi massal ke banyak penerima (Telegram/WA/email) dengan aman & terukur.

## Pola Terverifikasi

1. **Sumber penerima** — CSV/DB (id, channel, preferensi).
2. **Template + variabel** — pesan templated dengan placeholder per penerima:
   ```
   Halo {nama}, paket {paket} kamu aktif sampai {expiry}.
   ```
3. **Throttle** — delay antar pesan (1-5 detik), batch kecil, jeda berkala.
4. **Idempoten** — track siapa yang sudah dikirim (jangan dobel).
5. **Laporan** — sent/failed/skipped + alasan gagal.

## Pitfall

- **Jangan spam** — batasi volume per jam/hari (rate-limit platform, blokir).
- Penerima yang gagal: retry 2-3x, lalu tandai; jangan loop.
- Personalisasi penting — pesan template tanpa nama = terasa spam.
- Opt-out/berhenti langganan — hormati (regulasi & sopan).
- Jangan kirim ke daftar yang tidak opt-in (spam = diblokir).

## Verifikasi

- [ ] Semua terkirim (sent + failed tercatat)
- [ ] Tidak ada dobel kirim (idempoten)
- [ ] Rate wajar (tidak kena limit)
- [ ] Laporan akhir lengkap

## Related

- `whatsapp-automation` / `telegram-session-management` — channel
- `retry-backoff-patterns` — retry gagal
- `automation-logging-monitoring` — log & laporan

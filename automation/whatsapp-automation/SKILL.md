---
name: whatsapp-automation
description: "Use when automating WhatsApp messages or broadcasts."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [whatsapp, automation, broadcast, message]
---

# WhatsApp Automation

Automasi WhatsApp (chat/broadcast) via Web API (Baileys/whatsapp-web.js) — untuk workflow sendiri, patuhi ToS & batas.

## Pola Terverifikasi

1. **Pilih library:**
   - `whatsapp-web.js` — berbasis Web (perlu sesi QR sekali)
   - `Baileys` — Multi-Device API (session string, lebih stabil untuk bot)
2. **Setup sesi** — scan QR sekali, simpan session (credentials):
   ```js
   const { default: makeWASocket } = require('@whiskeysockets/baileys');
   // simpan auth state ke file, muat ulang di run berikutnya
   ```
3. **Kirim pesan** — ke kontak/grup; batch dengan delay antar pesan.
4. **Broadcast** — daftar penerima dari CSV; throttle (jangan 100 pesan sekaligus).
5. **Monitor** — cek status terkirim (delivered/read).

## Pitfall

- **Nomor bisa diblokir** untuk spam/broadcast massal — throttle ketat, batasi volume harian.
- Sesi WA Multi-Device terikat nomor — backup credentials.
- Jangan broadcast ke nomor yang tidak opt-in (spam = diblokir).
- WhatsApp Web butuh sesi aktif — jangan logout paksa.

## Verifikasi

- [ ] Sesi tersimpan & bisa dipakai ulang tanpa QR ulang
- [ ] Pesan terkirim (status delivered)
- [ ] Tidak kena rate-limit/block (volume wajar)

## Related

- `bulk-message-sending` — kirim massal
- `session-cookie-persistence` — simpan sesi
- `telegram-session-management` — Telegram version

---
name: browser-fingerprint-spoofing
description: "Use when browser fingerprint detection blocks automation."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [fingerprint, spoofing, browser, anti-detection]
---

# Browser Fingerprint Consistency

Membuat fingerprint browser konsisten & realistis agar automasi tidak terdeteksi (untuk workflow sendiri).

## Prinsip Terverifikasi

1. **Konsistensi > kecanggihan** — fingerprint yang konsisten antar session lebih penting daripada banyak teknik.
2. **Jangan ubah di tengah sesi** — UA, viewport, timezone, bahasa harus SAMA sepanjang session (cookies/clearance terikat).
3. **Paling sering dicek:** `navigator.webdriver`, UA, viewport, timezone, bahasa, WebGL vendor, canvas.

## Pola

- **UA & viewport**: set sesuai device sungguhan (mis. Windows + Chrome terbaru).
- **Timezone/bahasa**: cocokkan dengan IP/proxy lokasi (jangan IP US + timezone WIB).
- **WebGL/canvas**: biarkan default kecuali terbukti diblokir.
- **Navigator props**: override minimal (`navigator.webdriver = false`) — jangan berlebihan.

## Pitfall

- **Jangan pasang semua teknik sekaligus** — makin banyak override makin aneh fingerprint-nya (terdeteksi sebagai bot).
- Pengalaman nyata: stealth/incognito/flags sering GAGAL di Google — masalahnya IP, bukan fingerprint. Cek `proxy-ip-rotation` dulu.
- Fingerprint yang berubah antar run = sesi login invalid.

## Verifikasi

- [ ] Fingerprint konsisten antar run
- [ ] Tidak terdeteksi di target (halaman load normal)
- [ ] IP vs fingerprint cocok (lokasi)

## Related

- `cli-vm-detection` — bedakan IP vs environment
- `proxy-ip-rotation` — ganti IP saat block
- `webdriver-detection-evasion` — deteksi navigator.webdriver

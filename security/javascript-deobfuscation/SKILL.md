---
name: javascript-deobfuscation
description: "Use when analyzing obfuscated JavaScript code."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [javascript, deobfuscation, reverse-engineering, security]
---

# JavaScript Deobfuscation

Menganalisis JavaScript yang di-obfuscate (untuk memahami anti-bot, lisensi, atau logika tersembunyi).

## Alur Terverifikasi

1. **Identifikasi jenis** — string array / base64 / eval-wrapping / control flow flattening.
2. **Beautify dulu** — `npx prettier --write file.js` atau online beautifier.
3. **Ekstrak string** — cari pola `atob(` / `String.fromCharCode(`:
   ```js
   // di console browser / node
   console.log(atob("aGVsbG8="))
   ```
4. **Ganti eval dengan log** — patuh untuk melihat hasil runtime: ganti `eval(x)` dengan `console.log(x)`.
5. **Cek AST** — untuk kasus kompleks: `npx esprima` / `ast-grep` untuk pola.

## Pitfall

- Jangan edit file asli tanpa backup — simpan versi beautified terpisah.
- Obfuscator modern (js-obfuscator, obfuscator.io) punya banyak lapisan — kerjakan luar-dalam.
- Beberapa script cek anti-tamper (integrity hash) — patching akan ketahuan; analisis dulu sebelum ubah.

## Verifikasi

- [ ] String ter-decode & struktur terbaca
- [ ] Logika utama (alur, URL, token) teridentifikasi
- [ ] Perubahan terdokumentasi (file terpisah, bukan overwrite)

## Related

- `python-deobfuscation` — versi Python
- `cli-vm-detection` — konteks anti-bot

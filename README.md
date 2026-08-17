# Hermes Skills — Paket Berbagi

Paket **154 skill** untuk Hermes Agent. Dikemas dari profile Hermes — tanpa skill Telegram/project pribadi pemilik.

## 📦 Isi Paket

| Kategori | Jumlah | Contoh skill |
|---|---|---|
| `automation` | ~38 | captcha-solving, cloudflare-turnstile, proxy-ip-rotation, bulk-* |
| `software-development` | ~25 | chrome-extension-dev, code-review, test-driven-development |
| `productivity` | ~15 | xlsx, docx, pdf, powerpoint, notion, google-workspace |
| `creative` | 17 | architecture-diagram, ascii-art, impeccable, comfyui, manim-video |
| `security` | ~10 | web-pentest, bug-bounty-recon, api-security-testing |
| `research` | ~9 | arxiv, deep-science-writer, remi, domain-intel |
| `devops` | ~6 | cloudflare-tunnel, sqlite-expert, postgres-patterns |
| + lainnya | ~35 | mlops, media, github, email, smart-home, dsb |

## 🚀 Cara Install (3 pilihan)

### Opsi 1 — Installer otomatis (PALING MUDAH) ⭐

**Windows:** double-click `install.bat`
**Linux/macOS:**
```bash
bash install.sh
```

Script akan otomatis menemukan folder skills Hermes kamu dan menyalin semua skill. Setelah selesai, restart Hermes.

### Opsi 2 — Jika kamu pakai AI Agent di Telegram / CLI

Kirim perintah ini ke agent kamu:
```
Jalankan installer skill Hermes: bash install.sh (Linux) atau install.bat (Windows)
```
Agent akan mengeksekusinya — kamu tidak perlu ekstrak file manual.

Atau dari CLI:
```bash
# salin folder skills ke lokasi Hermes
cp -r <folder-paket>/<kategori> ~/.hermes/skills/    # Linux
# Windows: salin ke %USERPROFILE%\AppData\Local\hermes\skills\
```

### Opsi 3 — Via git (jika pakai GitHub)
```bash
# jika paket ini ada di repo GitHub:
hermes skills tap add <owner>/<repo>
hermes skills install <nama-skill>
```

## ✅ Setelah Install
- Jalankan `hermes skills list` untuk verifikasi
- Atau tanya agent: "list semua skill yang kamu punya"

## ⚠️ Catatan
- Paket sudah disanitasi — tidak mengandung project pribadi pemilik
- Skill dengan API key eksternal (Bright Data, Dataify, dll) perlu setup manual — baca SKILL.md masing-masing
- `deep-science-writer` butuh dependensi eksternal (Zotero, Exa) — lihat isinya sebelum dipakai penuh

---
*Dibuat: 2026-08-17 | Sumber: profile Hermes*

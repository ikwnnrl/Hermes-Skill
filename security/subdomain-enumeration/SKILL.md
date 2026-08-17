---
name: subdomain-enumeration
description: "Use when discovering subdomains of a target domain."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [subdomain, enumeration, recon, dns]
---

# Subdomain Enumeration

Menemukan subdomain target: passive dulu → active belakangan. **Hanya untuk target berizin (bug bounty, aplikasi sendiri).**

## Alur Terverifikasi

### 1. Passive (tanpa sentuh target)
- **Certificate transparency:** `https://crt.sh/?q=%25.target.com` — daftar semua sertifikat
- **Search engines / OSINT:** Google dorking, GitHub, Wayback
- **DNS datasets:** securitytrails, virustotal (jika ada API key)

### 2. Active (rate-limit!)
- **Brute force subdomain:**
  ```bash
  # dnsx (massive, pakai resolvers)
  subfinder -d target.com -all | dnsx -silent
  # ffuf untuk HTTP
  ffuf -w subdomains.txt -u http://target.com -H "Host: FUZZ.target.com" -rate 50
  ```
- **Brute sub-subdomain:** temukan subdomain → brute lagi di bawahnya (ex: api.target.com → v1.api.target.com)

### 3. Validasi & simpan
- Filter yang resolve (bukan NXDOMAIN)
- Catat IP + tech (jika bisa)
- Simpan ke file untuk tahap scan berikutnya

## Pitfall

- **Passive dulu, active belakangan** — active menyentuh target, bisa kena rate-limit/ban.
- Wildcard DNS (`*.target.com`) — semua brute force resolve; deteksi & handle.
- Rate-limit active brute (ffuf `-rate`, jangan hammer).
- Out-of-scope subdomain → jangan disentuh.

## Verifikasi

- [ ] Daftar subdomain tersimpan (resolve + IP)
- [ ] Passive + active digabung (dedup)
- [ ] Wildcard terdeteksi
- [ ] Tidak ada out-of-scope yang disentuh

## Related

- `bug-bounty-recon` — tahap recon penuh
- `domain-intel` — passive recon official
- `web-vulnerability-scanning` — scan hasil temuan

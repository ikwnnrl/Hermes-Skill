---
name: bug-bounty-recon
description: "Use when starting bug bounty recon on a target."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bug-bounty, recon, subdomain, osint, security]
---

# Bug Bounty Recon

Recon lengkap sebelum hunting: passive dulu → baru active. **Hanya untuk target dengan izin (program bug bounty resmi, aplikasi sendiri, lab/CTF).**

## Alur Terverifikasi

1. **Scope mapping** — baca scope program (in-scope/out-of-scope) — WAJIB sebelum apa pun.
2. **Passive recon** (tanpa sentuh target):
   - Subdomain: crt.sh, certificate transparency, DNS records
   - Tech fingerprint: wappalyzer-style (CVE dari versi)
   - Google dorking: `site:target.com inurl:admin`
   - OSINT: GitHub, pastebin, Wayback Machine (`web.archive.org`)
3. **Active recon** (hati-hati, rate-limit):
   - Subdomain brute: ffuf/dnsx (wordlist)
   - Port scan dasar: nmap top-100 (jika diizinkan scope)
   - Endpoint discovery: robots.txt, sitemap, JS files
4. **Catat aset** — simpan daftar: subdomain, IP, tech stack, endpoint menarik (admin, API, upload).

## Pitfall

- **Jangan sentuh out-of-scope** — itu pelanggaran program, bisa kena hukum.
- Passive dulu, active belakangan — hindari noise & ban.
- Rate-limit semua active scan (ffuf `-rate`, nmap `--min-rate` rendah).
- Simpan semua temuan — jangan hanya di memori.

## Verifikasi

- [ ] Scope dipahami (in/out)
- [ ] Passive recon lengkap (subdomain, tech, OSINT)
- [ ] Active recon rate-limited & tercatat
- [ ] Daftar aset tersimpan untuk tahap scanning

## Related

- `web-pentest` — skill official (metodologi lengkap)
- `web-vulnerability-scanning` — lanjutan setelah recon
- `domain-intel` — passive recon official

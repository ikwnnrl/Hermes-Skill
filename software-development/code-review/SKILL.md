---
name: code-review
description: "Use when reviewing code quality before merging."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [code-review, quality, best-practices, merge]
---

# Code Review (General)

Review kualitas kode sebelum merge — versi umum (tanpa ketergantungan GitHub/PR).

## Fokus Review

1. **Kebenaran** — logika benar? Edge case? Race condition?
2. **Keamanan** — secret di code? Input tidak divalidasi? Injections?
3. **Kebersihan** — duplikasi (DRY), dead code, nama variabel jelas.
4. **Performa** — N+1 query, loop tidak perlu, resource leak.
5. **Consistency** — mengikuti gaya & pola project.

## Alur Terverifikasi

1. Baca diff/perubahan lengkap (jangan hanya file yang "berubah").
2. Cek alur utama dulu, lalu edge case.
3. Tulis komentar spesifik (file:line), bukan opini umum.
4. Kategorikan: blocker (harus fix) vs nit (nice-to-have).
5. Verifikasi fix — jangan approve tanpa cek.

## Pitfall

- Jangan review hanya dari nama file — baca isi.
- Secret yang ter-commit = blocker, bukan nit.
- Perubahan besar tanpa test = minta test dulu.

## Verifikasi

- [ ] Semua blocker sudah di-fix
- [ ] Tidak ada secret/credential di diff
- [ ] Perubahan diuji (test/run manual)

## Related

- `github-code-review` — review PR via gh
- `requesting-code-review` — pre-commit review
- `test-driven-development` — test sebelum kode

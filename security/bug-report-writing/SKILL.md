---
name: bug-report-writing
description: "Use when writing bug bounty reports for submission."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [bug-bounty, report, writing, poc, severity]
---

# Bug Report Writing

Menulis laporan bug bounty yang jelas & profesional — biar temuan diterima (bukan di-duplicate/closed).

## Struktur Laporan yang Baik

```markdown
# [Severity] Vulnerability Title

## Summary
Satu paragraf: apa bugnya, di mana, kenapa penting.

## Steps to Reproduce (PoC)
1. Request yang tepat (method, URL, headers, body)
2. Response yang diterima
3. Kenapa ini vulnerability (impact)

## Impact
Apa dampak nyata: data apa yang bisa diakses/diubah, siapa yang terpengaruh.

## Remediation
Saran fix konkret (sesuai best practice).

## Affected
- URL/endpoint
- Parameter
- Versi (jika relevan)
```

## Aturan Terverifikasi

1. **PoC minimal & reproducible** — step-by-step lengkap, bisa diikuti orang lain.
2. **Impact jujur** — jangan overclaim; sebut batasan (mis. "hanya data user sendiri").
3. **Satu laporan = satu bug** — jangan campur beberapa issue.
4. **Severity sesuai framework** — CVSS / program's rating (critical/high/medium/low).
5. **Jangan sertakan data sensitif** — redact info pribadi korban/akun.

## Pitfall

- Laporan tanpa PoC = sering di-close sebagai "N/A" atau informational.
- Duplicate: cek program/tracker dulu sebelum submit.
- Screenshot/video membantu tapi jangan gantikan langkah tertulis.
- Bahasa: ikuti bahasa program (banyak yang terima EN/ID).

## Verifikasi

- [ ] PoC reproducible (orang lain bisa ikuti)
- [ ] Impact jelas & jujur
- [ ] Severity sesuai framework
- [ ] Tidak ada data sensitif bocor di laporan

## Related

- `web-pentest` — template pentest-report.md official
- `bug-bounty-recon` / `web-vulnerability-scanning` — sumber temuan
- `api-security-testing` — temuan API

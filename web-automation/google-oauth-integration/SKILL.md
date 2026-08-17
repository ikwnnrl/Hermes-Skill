---
name: google-oauth-integration
description: "Use when integrating Google OAuth into your own app."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [google-oauth, integration, oauth2, app]
---

# Google OAuth Integration

Integrasi Google OAuth 2.0 ke aplikasi sendiri (login dengan Google untuk user).

## Alur Terverifikasi

1. **Buat OAuth client** di Google Cloud Console (Web/Desktop app) — simpan client_id & secret di env.
2. **Redirect user** ke authorization URL:
   ```
   https://accounts.google.com/o/oauth2/v2/auth?client_id=...&redirect_uri=...&response_type=code&scope=...
   ```
3. **Tukar code → token** di callback (server-side):
   ```python
   requests.post("https://oauth2.googleapis.com/token", data={...})
   ```
4. **Simpan token** (access + refresh) — refresh token untuk long-lived access.
5. **Panggil API Google** dengan `Authorization: Bearer <access_token>`.

## Pitfall

- Secret TIDAK boleh di frontend — tukar code di server.
- Refresh token: minta `access_type=offline` + `prompt=consent` sekali saja.
- Bedakan dengan flow `google-oauth-authentication` (login browser untuk akun orang lain) — ini integrasi ke app sendiri.

## Verifikasi

- [ ] Login Google → user terautentikasi
- [ ] Token tersimpan & refresh jalan
- [ ] API call dengan token sukses

## Related

- `google-oauth-authentication` — login browser via Puppeteer
- `google-oauth-automation` — multi-akun + deploy

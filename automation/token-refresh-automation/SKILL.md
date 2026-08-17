---
name: token-refresh-automation
description: "Use when refreshing access tokens before they expire."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [token, refresh, oauth, session, automation]
---

# Token Refresh Automation

Me-refresh access token sebelum expire agar automasi tidak putus di tengah.

## Pola Terverifikasi

1. **Ketahui siklus hidup token** — access (pendek, menit-jam) vs refresh (panjang, hari).
2. **Refresh proaktif** — refresh sebelum expire (mis. 80% dari masa hidup), bukan setelah 401:
   ```python
   resp = requests.post(TOKEN_URL, data={
       "grant_type": "refresh_token",
       "refresh_token": refresh,
       "client_id": ...,
       "client_secret": ...,
   })
   new_access = resp.json()["access_token"]
   ```
3. **Simpan token baru** — update storage sesi (file/env/keystore).
4. **Handle 401 di tengah** — retry sekali dengan refresh, baru gagal total.
5. **Refresh token juga bisa expire** — deteksi → butuh login ulang.

## Pitfall

- Jangan refresh tiap request — boros & bisa kena rate-limit.
- Refresh token sangat sensitif — simpan aman, jangan di log.
- Beberapa provider hanya izinkan 1 refresh aktif (refresh lama invalid) — handle race.
- Jangan hardcode expiry; baca dari response (`expires_in`).

## Verifikasi

- [ ] Token di-refresh sebelum expire (tanpa 401)
- [ ] 401 handling: retry refresh → sukses
- [ ] Refresh token expire → login ulang (bukan loop refresh)

## Related

- `session-cookie-persistence` — simpan token
- `google-oauth-automation` — refresh OAuth Google
- `error-detection-recovery` — recovery otomatis

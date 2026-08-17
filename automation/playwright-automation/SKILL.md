---
name: playwright-automation
description: "Use when automating browsers with Playwright."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [playwright, browser, automation, scraping]
---

# Playwright Automation

Automasi browser dengan Playwright — alternatif Puppeteer (auto-wait lebih baik, multi-browser).

## Kelebihan Playwright vs Puppeteer

- Auto-wait bawaan (`click()` menunggu elemen siap) — lebih sedikit race condition.
- Multi-browser: Chromium, Firefox, WebKit.
- Context isolation — mudah multi-akun (tiap context = profil terpisah).
- Network interception lebih kuat (route/mock).

## Pola Terverifikasi

```python
from playwright.sync_api import sync_playwright

with sync_playwright() as p:
    browser = p.chromium.launch(headless=False)
    ctx = browser.new_context(user_agent="...", locale="id-ID")
    page = ctx.new_page()
    page.goto("https://target.com")
    page.fill('input[name="username"]', "user")
    page.click('button[type="submit"]')
    page.wait_for_url("**/dashboard")
    ctx.storage_state(path="state.json")   # simpan sesi
    browser.close()
```

## Pitfall

- Context per akun — jangan share context antar akun (cookie nyampur).
- `storage_state` = simpan sesi antar run (mirip `session-cookie-persistence`).
- Auto-wait bisa salah tunggu (elemen ada tapi hidden) — gunakan `expect`/assertion.
- Playwright butuh install browser: `playwright install chromium`.

## Verifikasi

- [ ] Navigasi & interaksi berjalan stabil
- [ ] Sesi tersimpan (storage_state) & bisa dipakai ulang
- [ ] Multi-akun terisolasi (context terpisah)

## Related

- `puppeteer-browser-automation` — alternatif Puppeteer
- `session-cookie-persistence` — simpan sesi
- `browser-automation` — umbrella

---
name: stripe-integration
description: "Use when integrating Stripe payments into an app."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [stripe, payment, webhook, checkout]
---

# Stripe Integration

Integrasi pembayaran Stripe untuk aplikasi/bot (checkout, webhook, verifikasi).

## Alur Terverifikasi

1. **Buat Checkout Session** (server-side):
   ```python
   stripe.checkout.Session.create(
       payment_method_types=["card"],
       line_items=[{"price": price_id, "quantity": 1}],
       mode="payment",
       success_url=...,
       cancel_url=...,
   )
   ```
2. **Redirect/kirim link** ke user.
3. **Webhook** — endpoint menerima `checkout.session.completed`; verifikasi signature dengan `stripe.Webhook.construct_event`.
4. **Fulfill** — enable akses/license (idempoten).
5. **Fallback** — cek status session via API jika webhook telat.

## Pitfall

- Webhook bisa terkirim dobel → fulfill harus idempoten.
- Verifikasi signature webhook WAJIB (jangan percaya body polos).
- Test mode vs live mode — pakai key berbeda, jangan tertukar.
- Stripe iDEAL/QR khusus negara tertentu — lihat skill `stripe-ideal-qr` untuk konteksnya.

## Verifikasi

- [ ] Checkout session berhasil dibuat
- [ ] Webhook diverifikasi & fulfill tepat satu kali
- [ ] Fallback status check jalan

## Related

- `stripe-checkout-flow` — detail alur checkout
- `telegram-bot-with-payment` — pola bot berbayar

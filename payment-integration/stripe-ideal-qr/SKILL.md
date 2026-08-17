---
name: stripe-ideal-qr
description: "Use when integrating Stripe iDEAL QR payments."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [stripe, ideal, qr, payment, netherlands]
---

# Stripe iDEAL QR

Pembayaran iDEAL via Stripe (Belanda). Catatan: iDEAL khusus pasar Belanda — untuk Indonesia gunakan QRIS/invoice lokal.

## Alur Terverifikasi

1. **Enable iDEAL** di dashboard Stripe (butuh merchant Belanda).
2. **Checkout Session** dengan `payment_method_types=["ideal"]`:
   ```python
   stripe.checkout.Session.create(
       payment_method_types=["ideal"],
       line_items=[{"price": price_id, "quantity": 1}],
       mode="payment",
       success_url=...,
       cancel_url=...,
   )
   ```
3. **User pilih bank** → redirect ke halaman bank → selesaikan pembayaran.
4. **Webhook** `checkout.session.completed` → fulfill (idempoten).

## Pitfall

- iDEAL tidak support recurring (subscription) di beberapa konfigurasi — cek dokumentasi.
- Hanya tersedia untuk merchant yang memenuhi syarat (bank Belanda).
- Kode `ideal` perlu diaktifkan terpisah di payment methods.

## Verifikasi

- [ ] Session iDEAL berhasil dibuat
- [ ] Alur bank selesai → webhook completed
- [ ] Fulfill tepat satu kali

## Related

- `stripe-integration` — integrasi Stripe umum
- `stripe-checkout-flow` — alur checkout

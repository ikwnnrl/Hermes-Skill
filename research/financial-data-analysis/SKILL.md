---
name: financial-data-analysis
description: "Use when analyzing financial/market data programmatically."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [finance, data-analysis, market, metrics]
---

# Financial Data Analysis

Analisis data finansial/market secara programatik (metrik, tren, visualisasi).

## Alur Terverifikasi

1. **Ambil data** — API finansial (yfinance, Alpha Vantage, dsb) atau CSV lokal.
2. **Bersihkan** — handling missing values, format tanggal, normalisasi mata uang.
3. **Hitung metrik** — return, MA, volatility, dsb (pandas).
4. **Visualisasi** — line/bar chart tren (matplotlib).
5. **Ringkas** — insight dalam 3-5 poin, bukan dump angka.

## Pitfall

- Rate limit API finansial ketat — batch request & cache.
- Data keuangan perlu tanggal jelas (timezone!) — jangan campur.
- Jangan klaim kausalitas dari korelasi sederhana.

## Verifikasi

- [ ] Data bersih & konsisten (tidak ada NaN tersisa di kolom penting)
- [ ] Metrik dihitung dengan benar (uji dengan dataset kecil yang diketahui)
- [ ] Visualisasi & ringkasan siap presentasi

---
name: python-deobfuscation
description: "Use when analyzing obfuscated Python code."
version: 1.0.0
author: Hermes User
license: MIT
platforms: [windows, linux, macos]
metadata:
  hermes:
    tags: [python, deobfuscation, reverse-engineering, pyarmor, security]
---

# Python Deobfuscation

Menganalisis kode Python yang di-obfuscate (pyarmor, base64-wrapped, marshal, dsb).

## Alur Terverifikasi

1. **Identifikasi lapisan**:
   - Base64/exec-wrapped → `base64.b64decode(...)`
   - `marshal.loads` / `pickle.loads` → decode lalu dump bytecode
   - PyArmor / Cython → butuh runtime khusus (lebih sulit)
2. **Decode lapisan demi lapisan**:
   ```python
   import base64, dis
   src = open("obf.py").read()
   decoded = base64.b64decode(src.split("'")[1])
   print(decoded.decode())          # lapisan 1
   # jika marshal: dis.dis(marshal.loads(decoded))
   ```
3. **Tulis hasil bersih** ke file baru (JANGAN overwrite asli).
4. **Untuk PyArmor** — ekstrak bytecode dari runtime, atau dump via `pyarmor` tools jika versi didukung.

## Pitfall

- PyArmor versi baru = enkripsi kuat; tidak selalu bisa di-decode penuh — kenali batasnya.
- Kode yang di-decode bisa memuat payload berbahaya — jalankan di sandbox/venv terisolasi.
- Selalu backup file asli sebelum eksperimen.

## Verifikasi

- [ ] Lapisan string ter-decode
- [ ] Alur utama terbaca (fungsi, URL, token)
- [ ] Hasil disimpan di file terpisah

## Related

- `javascript-deobfuscation` — versi JS
- `python-debugpy` — debugging Python

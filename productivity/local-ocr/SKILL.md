---
name: local-ocr
description: "OCR screenshots/images locally without the vision API."
version: 1.0.0
author: Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [OCR, Screenshots, Vision-Fallback, Image-Text-Extraction, RapidOCR]
    related_skills: [ocr-and-documents]
---

# Local OCR (Images & Screenshots)

Use when the user wants text read out of a **PNG/JPG screenshot or image** and the
vision API is unavailable (quota exhausted, provider down), or when OCR should run
fully locally. Complements `ocr-and-documents` (which covers PDFs/scans) — for PDFs
prefer pymupdf/marker-pdf from that skill; this skill is for standalone images.

## Why rapidocr_onnxruntime

- Pure pip — no system binaries (no tesseract install needed), no huge torch downloads (unlike easyocr)
- Fast on CPU, single ~15MB onnx model bundle
- Works on Windows/Linux/macOS, including git-bash on Windows

## Install

```bash
pip install rapidocr_onnxruntime
```

Verify import (note: there is NO `__version__` attribute — don't check via that):
```bash
python -c "from rapidocr_onnxruntime import RapidOCR; print('ok')"
```

## Basic usage (Windows-safe)

On Windows consoles, force UTF-8 stdout so non-ASCII text doesn't crash printing:

```python
import sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
from rapidocr_onnxruntime import RapidOCR

engine = RapidOCR()
result, elapse = engine(r"C:\path\to\screenshot.png")  # list of [box, text, conf] or None
if result:
    for box, text, conf in result:
        print(f"[{conf:.2f}] {text}")
```

Run with `PYTHONIOENCODING=utf-8 python -u script.py` on Windows.

## Pitfalls (learned the hard way)

1. **Results are NOT in reading order.** Sort by box y before printing, else lines come out scrambled:
   ```python
   rows = sorted(result, key=lambda r: (r[0][0][1] // 8, r[0][0][0]))
   ```
2. **UI-truncated text is unrecoverable.** If the source UI shows `…` (ellipsis truncation, e.g. long
   skill lists in a terminal), OCR cannot read what isn't rendered — it's a source limitation, not an
   OCR failure. Say so explicitly instead of guessing the hidden text.
3. **Small/cramped text → crop + upscale first.** 2× LANCZOS upscale of the region noticeably
   improves recall:
   ```python
   from PIL import Image
   crop = img.crop((x0, y0, x1, y1)).resize(((x1-x0)*2, (y1-y0)*2), Image.LANCZOS)
   ```
   Run OCR on the upscaled crop, then sort by y for reading order.
4. **`engine()` returns `(result, elapse)`** — always unpack both; result is `None` when no text found.
5. Terminal-style screenshots OCR well with default settings; antialiased UI text may need the upscale trick.

## Verification

After OCR, spot-check confidence values (≥0.90 is usually clean; 0.5–0.9 flag for review) and
cross-check against known strings in the image (e.g. version numbers, headers) before reporting
the full extraction as correct.

---
name: word-document-automation
description: Create, inspect, edit, and verify Microsoft Word .docx files, including print-ready one-character-per-page signage and stencil templates.
---

# Word Document Automation

Use for programmatic `.docx` creation/editing, especially when preserving a supplied template or producing print-ready pages.

## Core workflow

1. Inspect the supplied `.docx` before editing: extract text and inspect `word/document.xml` for page size, margins, paragraph alignment, font, size, and section properties.
2. Confirm the intended physical output from the reference image. Distinguish:
   - ordinary centered text inside margins;
   - glyph scaled to nearly fill the physical sheet;
   - stencil/cutout use, where counters in A/B/D/O/P/R require bridges.
3. Back up the destination before a major overwrite.
4. Preserve the OPC/ZIP package; replace only necessary XML parts.
5. For one-character-per-page output, remove spaces unless requested, retain punctuation, and add explicit `pageBreakBefore` to every paragraph after the first.
6. Set paragraph left/right indents and spacing explicitly to zero. Page margins and paragraph indents are separate controls.
7. Fit each glyph independently. Wide glyphs (`M`, `W`) usually determine width; narrow glyphs (`I`, punctuation) should remain visually tall rather than merely sharing one font size.
8. For “full paper” signage, target the printable area—not the theoretical paper edge—unless the printer supports borderless output. Use small safety margins and center horizontally/vertically.
9. Verify the resulting ZIP, extracted character sequence, font declarations, page-break count, section dimensions/margins, and output path.
10. Report the overwritten path, backup path, page count, and print caveat concisely.

## User-facing interpretation pitfall

When the user says “left/right full” and supplies a screenshot, do not assume they mean zero paragraph indents only. They may mean **enlarge/stretch the visible glyph until it nearly spans the sheet**. Inspect the screenshot, restate that visual target, then implement only after their normal approval phrase when required.

## Practical notes

- A4 portrait OOXML size is commonly `11906 × 16838` twips.
- `0.5 cm ≈ 283` twips.
- Word font size uses half-points (`w:sz=960` → 480 pt).
- `Arial Black` is a robust default for painted fence lettering: bold, simple, readable at distance.
- A screenshot showing a glyph touching the right page edge may represent clipping, not a desirable print result. Preserve a printer-safe edge unless borderless printing is explicit.

See `references/full-page-lettering.md` for a compact implementation/verification recipe.

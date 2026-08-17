# Full-page lettering recipe

## Input semantics

- Convert requested phrase to uppercase when the signage reference uses capitals.
- Ignore whitespace for page generation unless blank separator pages are requested.
- Keep punctuation (`.`, `,`, `&`) as its own page.

## OOXML layout

For each glyph:

- one centered paragraph;
- `w:ind` left/right/firstLine/hanging = `0` where applicable;
- paragraph before/after spacing = `0`;
- explicit page break before paragraphs 2..N;
- section `w:vAlign=center` for vertical centering;
- A4 portrait with a small printer-safe margin (example: 283 twips / 0.5 cm).

Use a heavy display face such as Arial Black. Fit glyph dimensions independently against usable width/height. Measure actual glyph bounds when possible rather than relying only on nominal point size. Apply a small safety factor to avoid Word/printer clipping.

## Verification checklist

1. DOCX opens as a valid ZIP; `testzip()` returns no bad member.
2. Extracted `w:t` sequence exactly matches expected characters.
3. Expected pages = number of retained characters.
4. Font declarations are consistent.
5. Page breaks = pages − 1.
6. Page size, margins, vertical alignment, paragraph indents verified in XML.
7. Destination exists and old file has a timestamped backup before overwrite.
8. Ideally render/print-preview representative wide, narrow, and punctuation pages (`M`, `I`, `.`, `&`) before claiming visual success.

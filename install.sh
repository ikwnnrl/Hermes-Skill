#!/usr/bin/env bash
# ============================================================
#  Hermes Skills — One-Command Installer
#  154 skills (package for sharing, no personal projects)
#  Usage:  bash install.sh   (or:  ./install.sh)
# ============================================================
set -e

echo "=============================================="
echo "  Hermes Skills Installer — 154 skills"
echo "=============================================="

# 1. Tentukan lokasi folder skills Hermes
if [ -n "$HERMES_HOME" ]; then
    SKILLS_DIR="$HERMES_HOME/skills"
elif [ -d "$HOME/AppData/Local/hermes/skills" ]; then
    SKILLS_DIR="$HOME/AppData/Local/hermes/skills"
elif [ -d "$HOME/.hermes/skills" ]; then
    SKILLS_DIR="$HOME/.hermes/skills"
else
    echo "❌ Folder skills Hermes tidak ditemukan."
    echo "   Cari lokasinya:  hermes status  atau  hermes config path"
    exit 1
fi

echo "📁 Target: $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"

# 2. Sumber paket
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR"
if [ ! -d "$SRC/automation" ] && [ -d "$SRC/skills/automation" ]; then
    SRC="$SCRIPT_DIR/skills"
fi
if [ ! -d "$SRC/automation" ]; then
    echo "❌ Struktur paket tidak dikenali. Pastikan folder 'automation' ada di sebelah script ini."
    exit 1
fi

COUNT=0

# 3. Temukan SEMUA folder yang berisi SKILL.md (termasuk nested)
#    lalu salin dengan mempertahankan struktur relatif dari SRC.
while IFS= read -r skill_md; do
    SKILL_DIR="$(dirname "$skill_md")"
    # path relatif dari SRC, mis. "automation/2captcha" atau "mlops/evaluation/x"
    REL="${SKILL_DIR#"$SRC"/}"
    # skip folder internal (.git, .hub, node_modules)
    case "$REL" in
        .git*|.hub*|node_modules*|__pycache__*) continue ;;
    esac
    DEST="$SKILLS_DIR/$REL"
    mkdir -p "$(dirname "$DEST")"
    cp -r "$SKILL_DIR" "$DEST" 2>/dev/null || cp -r "$SKILL_DIR/." "$DEST"/
    COUNT=$((COUNT+1))
done < <(find "$SRC" -name "SKILL.md" -not -path "*/.git/*" -not -path "*/.hub/*" -not -path "*/node_modules/*" -not -path "*/__pycache__/*")

echo "✅ $COUNT skill berhasil diinstall ke $SKILLS_DIR"

# 4. Verifikasi
echo ""
echo "🔍 Verifikasi..."
FOUND=$(find "$SKILLS_DIR" -name "SKILL.md" -not -path "*/.hub/*" 2>/dev/null | wc -l)
echo "   SKILL.md terdeteksi: $FOUND"

if [ "$FOUND" -ge 100 ]; then
    echo ""
    echo "=============================================="
    echo "  🎉 SUKSES! Restart Hermes / mulai sesi baru"
    echo "  Skill otomatis terdeteksi."
    echo "  Cek:  hermes skills list"
    echo "=============================================="
else
    echo ""
    echo "⚠️  Jumlah skill kurang dari 100 — periksa struktur paket."
fi

#!/bin/sh
# Genera el CV en PDF desde la página /cv.html del sitio compilado.
# Uso: scripts/build-cv-pdf.sh [carpeta_del_sitio_compilado]   (default: _site)
set -e
SITE="${1:-_site}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/assets/Matias-Gil-Echavarria-CV.pdf"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
  --no-pdf-header-footer --virtual-time-budget=8000 \
  --print-to-pdf="$OUT" "file://$(cd "$SITE" && pwd)/cv.html" 2>/dev/null
cp "$OUT" "$ROOT/assets/Matias-Gil-CV.pdf"   # nombre viejo, para links ya compartidos
echo "CV generado: $OUT"

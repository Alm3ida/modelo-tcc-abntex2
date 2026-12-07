#!/usr/bin/env bash
# Compila latex/$MAIN.tex (padrão: latex/main.tex) e verifica o log.
#   bash scripts/build-pdf.sh             compila
#   CLEAN=1 bash scripts/build-pdf.sh     apaga auxiliares antes (compilação do zero)
#   OPEN_PDF=1 bash scripts/build-pdf.sh  abre o PDF no visualizador padrão
#   MAIN=outro bash scripts/build-pdf.sh  compila latex/outro.tex
set -euo pipefail
source "$(dirname "$0")/_ambiente.sh"
cd "$TEXDIR"

if ! command -v pdflatex &>/dev/null; then
  echo "pdflatex não encontrado. Veja a seção 'Instalação' do README.md."
  exit 1
fi

if command -v latexmk &>/dev/null; then
  # Sem CLEAN, o latexmk reaproveita .toc/.lof/.lot (sumário e listas)
  if [[ "${CLEAN:-0}" == "1" ]]; then
    latexmk -C -quiet "$MAIN.tex" 2>/dev/null || true
  fi
  latexmk -pdf -interaction=nonstopmode -file-line-error -f "$MAIN.tex" || true
else
  echo "latexmk não instalado; usando pdflatex + bibtex..."
  pdflatex -interaction=nonstopmode "$MAIN.tex" || true
  bibtex "$MAIN" || true
  pdflatex -interaction=nonstopmode "$MAIN.tex" || true
  pdflatex -interaction=nonstopmode "$MAIN.tex" || true
fi

if [[ ! -f "$MAIN.pdf" ]]; then
  echo "Falha na compilação. Veja: $TEXDIR/$MAIN.log"
  exit 1
fi

# Verificação do log: erros, referências e citações indefinidas
STATUS=0
if grep -qE '^!|^[^:]+:[0-9]+: ' "$MAIN.log"; then
  echo ""
  echo "ERROS no log ($TEXDIR/$MAIN.log):"
  grep -nE '^!|^[^:]+:[0-9]+: ' "$MAIN.log" | head -20
  STATUS=1
fi
if grep -qiE 'undefined (references|citations)|Reference .* undefined|Citation .* undefined' "$MAIN.log"; then
  echo ""
  echo "Referências ou citações indefinidas:"
  grep -iE 'Reference .* undefined|Citation .* undefined' "$MAIN.log" | sort -u | head -20
  STATUS=1
fi

echo ""
echo "PDF: $TEXDIR/$MAIN.pdf"
if [[ "${OPEN_PDF:-0}" == "1" ]]; then
  (open "$MAIN.pdf" || xdg-open "$MAIN.pdf") >/dev/null 2>&1 || true
fi
exit $STATUS

#!/usr/bin/env bash
# Instala, via tlmgr, os pacotes LaTeX usados pelo modelo (TeX Live/BasicTeX).
# Pede a senha de administrador uma vez. Pode levar alguns minutos.
set -euo pipefail
source "$(dirname "$0")/_ambiente.sh"

command -v tlmgr &>/dev/null || { echo "tlmgr não encontrado. Instale o TeX Live, MacTeX ou BasicTeX primeiro."; exit 1; }

SUDO=""
[[ -w "$(kpsewhich -var-value TEXMFDIST 2>/dev/null || echo /)" ]] || SUDO="sudo"

echo "==> Instalando pacotes LaTeX (não interrompa com Ctrl+C)..."
$SUDO tlmgr update --self
$SUDO tlmgr install \
  latexmk \
  latexdiff \
  collection-langportuguese \
  collection-fontsrecommended \
  abntex2 \
  memoir \
  algorithms \
  algorithmicx \
  listings \
  xcolor \
  colortbl \
  multirow \
  microtype \
  morefloats \
  float \
  caption \
  setspace \
  epstopdf \
  lastpage \
  hyperref \
  bookmark \
  babel-english \
  hyphen-english \
  hyphen-portuguese \
  txfonts \
  cm-super \
  ulem \
  pdfpages \
  tools

echo ""
echo "Pronto. Teste com: bash scripts/build-pdf.sh"

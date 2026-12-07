#!/usr/bin/env bash
# macOS: instala o BasicTeX (se preciso) e os pacotes usados pelo modelo.
# Linux e Windows: veja a seção "Instalação" do README.md.
set -euo pipefail
source "$(dirname "$0")/_ambiente.sh"

if [[ "$(uname)" != "Darwin" ]]; then
  echo "Este script é para macOS. Veja a seção 'Instalação' do README.md."
  exit 1
fi

if command -v pdflatex &>/dev/null; then
  echo "==> pdflatex encontrado: $(command -v pdflatex)"
else
  command -v brew &>/dev/null || { echo "Instale o Homebrew (https://brew.sh) ou o MacTeX (https://tug.org/mactex/)."; exit 1; }
  echo "==> Instalando o BasicTeX (a senha do Mac será pedida)..."
  brew install --cask basictex
  eval "$(/usr/libexec/path_helper -s)"
  export PATH="/Library/TeX/texbin:${PATH}"
fi

if ! command -v pdflatex &>/dev/null; then
  echo "pdflatex ainda não está no PATH. Abra um novo terminal e rode:"
  echo "  bash scripts/install-tex-packages.sh"
  exit 1
fi

exec bash "$(dirname "$0")/install-tex-packages.sh"

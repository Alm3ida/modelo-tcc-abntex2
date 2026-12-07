# Trecho comum aos scripts: coloca o TeX no PATH (macOS/Linux) e define nomes.
# Uso: source "$(dirname "$0")/_ambiente.sh"

# macOS (BasicTeX/MacTeX): /Library/TeX/texbin
if [[ -d /Library/TeX/texbin ]]; then
  export PATH="/Library/TeX/texbin:${PATH:-}"
fi
if [[ -x /usr/libexec/path_helper ]]; then
  eval "$(/usr/libexec/path_helper -s)" 2>/dev/null || true
  [[ -d /Library/TeX/texbin ]] && export PATH="/Library/TeX/texbin:${PATH}"
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEXDIR="$ROOT/latex"
# Nome do arquivo principal, sem .tex (padrão: main). Ex.: MAIN=tcc bash scripts/build-pdf.sh
MAIN="${MAIN:-main}"
MAIN="${MAIN%.tex}"

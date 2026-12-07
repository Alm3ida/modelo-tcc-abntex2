#!/usr/bin/env bash
# Gera um PDF com as alterações marcadas (latexdiff) entre uma versão do git e o
# texto atual, para enviar ao orientador. Inserções em verde sublinhado,
# remoções em vermelho riscado.
#   bash scripts/build-diff-pdf.sh <ref-git>    ex.: v1-orientador, HEAD~5, main
# Saída: latex/_diff/diff.pdf
# Requer: git, latexdiff (vem com o TeX Live/MacTeX; no BasicTeX: tlmgr install latexdiff)
set -euo pipefail
source "$(dirname "$0")/_ambiente.sh"

REF="${1:-}"
if [[ -z "$REF" ]]; then
  echo "Uso: bash scripts/build-diff-pdf.sh <ref-git>   (tag, branch ou commit)"
  echo "Dica: marque cada versão entregue com: git tag v1-orientador"
  exit 1
fi
command -v latexdiff &>/dev/null || { echo "latexdiff não encontrado."; exit 1; }

WORK="$TEXDIR/_diff"
rm -rf "$WORK"
mkdir -p "$WORK/antes"

# Versão antiga da pasta latex/ inteira (capítulos em arquivos separados)
git -C "$ROOT" archive "$REF" latex | tar -x -C "$WORK/antes"

cd "$TEXDIR"
latexdiff \
  --flatten \
  --type=UNDERLINE \
  --math-markup=whole \
  --graphics-markup=new-only \
  --exclude-textcmd="section,subsection,subsubsection,chapter" \
  --exclude-safecmd="cite,citeonline,citeauthor,citeyear" \
  --config="PICTUREENV=(?:picture|DIFnomarkup|algorithmic|algorithm|tikzpicture|lstlisting|tabular|longtable)[\w\d*@]*" \
  "$WORK/antes/latex/$MAIN.tex" "$MAIN.tex" > "diff.tex" 2> "$WORK/latexdiff.log"

python3 - <<'PY'
import re
p = "diff.tex"
s = open(p, encoding="utf-8").read()
s = re.sub(r"\\providecommand\{\\DIFadd\}\[1\]\{.*\}\s*%DIF PREAMBLE",
           lambda m: r"\providecommand{\DIFadd}[1]{{\protect\color[rgb]{0,0.5,0.15}\uline{#1}}} %DIF PREAMBLE", s)
s = re.sub(r"\\providecommand\{\\DIFdel\}\[1\]\{.*\}\s*%DIF PREAMBLE",
           lambda m: r"\providecommand{\DIFdel}[1]{{\protect\color[rgb]{0.8,0,0}\sout{#1}}} %DIF PREAMBLE", s)
s = re.sub(r"\\DIF(?:add|del)(?:begin|end)FL\s*(\\hline)", r"\1", s)
s = re.sub(r"^\\item%DIFAUXCMD\n", "", s, flags=re.M)
# as listagens já tratam os acentos com literate; a linha do latexdiff conflita
s = s.replace("\\lstset{extendedchars=\\true,inputencoding=utf8}", "")
s = s.replace("\\begin{document}", "\\setlength{\\emergencystretch}{3em}\\sloppy\n\\begin{document}", 1)
open(p, "w", encoding="utf-8").write(s)
PY

# Compila na pasta latex/ (caminhos relativos de figuras e perfis continuam válidos)
latexmk -pdf -interaction=nonstopmode -f -outdir="$WORK" diff.tex > "$WORK/build.log" 2>&1 || true
mv diff.tex "$WORK/"

if [[ -f "$WORK/diff.pdf" ]]; then
  echo "PDF comparativo: $WORK/diff.pdf"
else
  echo "Falhou. Veja $WORK/build.log e $WORK/latexdiff.log"
  exit 1
fi

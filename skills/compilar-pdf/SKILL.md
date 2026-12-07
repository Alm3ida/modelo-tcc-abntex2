---
name: compilar-pdf
description: Compila o TCC (latex/main.tex) em PDF e verifica erros, referências e citações indefinidas. Use depois de qualquer edição em latex/, quando pedirem para "gerar o PDF", "compilar" ou quando o PDF mostrar "??".
---

# Compilar o PDF

1. Na raiz do repositório, rode:

   ```bash
   bash scripts/build-pdf.sh
   ```

   Variantes: `CLEAN=1` (compila do zero, útil quando o sumário ou as listas ficam desatualizados),
   `OPEN_PDF=1` (abre o PDF), `MAIN=outro` (compila `latex/outro.tex`).

2. Leia o fim da saída:
   - **Código de saída 0** e a linha `PDF: .../latex/main.pdf`: pronto.
   - **"ERROS no log"**: abra `latex/main.log` na linha indicada (formato `arquivo:linha: mensagem`)
     e corrija o `.tex`. Causas comuns: chave `{` sem par, `_` ou `%` ou `&` fora de modo matemático
     (escape com `\_`, `\%`, `\&`), ambiente sem `\end`, figura com caminho errado.
   - **"Referências ou citações indefinidas"**: um `\ref{x}` sem `\label{x}` correspondente, ou um
     `\cite{y}` sem entrada `y` em `latex/bibliografia.bib`. Corrija o rótulo ou a chave; não remova
     a citação para "passar".

3. Se `pdflatex` não existir, siga a seção "Instalação" do `README.md` (macOS: `bash scripts/install-tex.sh`).
   Pacote faltando (`File 'x.sty' not found`): `tlmgr install x` (TeX Live/BasicTeX) ou deixe o MiKTeX instalar.

4. Avisos `Overfull \hbox` não impedem o PDF, mas indicam texto saindo da margem: reescreva a frase,
   quebre URLs longas ou reduza a largura da tabela.

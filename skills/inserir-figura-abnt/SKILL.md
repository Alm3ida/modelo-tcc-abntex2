---
name: inserir-figura-abnt
description: Insere uma figura ou tabela no TCC no padrão ABNT (título acima, fonte abaixo, citada antes no texto, label com prefixo). Use quando pedirem para adicionar, trocar ou corrigir uma figura, gráfico, imagem ou tabela.
---

# Inserir figura ou tabela (ABNT)

1. **Arquivo.** Figura do autor em `latex/figures/` (PDF vetorial de preferência, PNG se for imagem
   raster). Figura adaptada de terceiros em `latex/figures/externas/`. Nome curto, minúsculo, sem
   espaços nem acentos (`fluxo-metodologia.pdf`).
   Tabela gerada por programa: salve só o `tabular` em `latex/tabelas/nome.tex`.

2. **Citação no texto antes do elemento**, dizendo o que observar:
   `A Figura~\ref{fig:fluxo-metodologia} mostra as etapas do trabalho, da coleta à análise.`

3. **Ambiente** logo depois do parágrafo que o cita:

   ```latex
   \begin{figure}[H]
       \caption{Etapas do trabalho.}
       \centering
       \includegraphics[width=0.85\textwidth]{figures/fluxo-metodologia.pdf}
       \fonte{Elaborado pelo autor (\ano).}
       \label{fig:fluxo-metodologia}
   \end{figure}
   ```

   Tabela: troque `figure` por `table`, `\includegraphics` por `\input{tabelas/nome}` (ou o
   `tabular` direto) e o prefixo por `tab:`.

4. **Fonte**, exatamente uma destas formas: `Elaborado pelo autor (\ano).`,
   `Adaptado de \citeonline{chave}.` ou, para reprodução sem alteração, `\citeonline{chave}.`
   Se citar alguém, a entrada precisa existir em `latex/bibliografia.bib` (skill `adicionar-referencia`).

5. **Título** curto, descritivo, com ponto final, sem "Figura que mostra...".
   Texto da figura legível (tamanho próximo ao da legenda) e em português.

6. Compile (skill `compilar-pdf`) e confira se a figura entrou na Lista de ilustrações
   (ou a tabela na Lista de tabelas) e se o número citado no texto bate.

# Regras de redação

Regras gerais para a escrita do TCC neste modelo. Confira sempre o manual de normalização da sua
instituição e as orientações do seu orientador: quando houver conflito, eles prevalecem.

Normas de referência: NBR 14724 (trabalhos acadêmicos), NBR 6023 (referências), NBR 10520 (citações),
NBR 6024 (numeração de seções), NBR 6027 (sumário), NBR 6028 (resumo).

## Figuras, tabelas, quadros, algoritmos e códigos

- Todo elemento é citado no texto **antes** de aparecer: "A Figura~\ref{fig:x} mostra...".
  O texto diz o que o leitor deve observar; o elemento não substitui a explicação.
- Título acima (`\caption{...}` antes do conteúdo) e fonte abaixo, com `\fonte{...}`:

  ```latex
  \begin{figure}[H]
      \caption{Título da figura.}
      \centering
      \includegraphics[width=0.8\textwidth]{figures/nome-da-figura.pdf}
      \fonte{Elaborado pelo autor (\ano).}
      \label{fig:nome-da-figura}
  \end{figure}
  ```

- A linha de fonte tem só uma destas formas, sem complementos:
  - `Elaborado pelo autor (ano).` para material próprio;
  - `Adaptado de \citeonline{chave}.` para material de terceiros modificado;
  - `\citeonline{chave}.` (ou "Autor (ano).") para reprodução sem alteração, se a instituição aceitar.
- Labels com prefixo: `fig:`, `tab:`, `eq:`, `alg:`, `cod:`, `cap:`, `sec:`, `ap:`, `an:`.
- Figuras geradas pelo autor em `latex/figures/` (PDF vetorial de preferência; PNG como alternativa).
  Figuras adaptadas de terceiros em `latex/figures/externas/`.
- Tabelas geradas por programa em `latex/tabelas/*.tex`, incluídas com `\input` dentro do ambiente
  `table`; o `\caption`, a `\fonte` e o `\label` ficam no capítulo.
- Equações numeradas e citadas pelo número: `Equação~\eqref{eq:x}`.

## Citações e referências

- Citação indireta: `\cite{chave}` gera "(AUTOR, ano)". Autor na frase: `\citeonline{chave}` gera "Autor (ano)".
- Citação direta curta (até três linhas): entre aspas, com página: `\cite[p.~10]{chave}`.
- Citação direta longa (mais de três linhas): ambiente `citacao`, sem aspas.
- Toda referência nova entra completa em `latex/bibliografia.bib`, com `doi` e `url` quando existirem.
  Em nomes que o BibTeX converte para maiúsculas, use acentos em LaTeX (`Associa{\c{c}}{\~a}o`).
- Só cite o que foi lido. Não invente referências, páginas ou DOIs.

## Linguagem

- Registro acadêmico em português, impessoal ("realizou-se", "este trabalho apresenta").
- Termos em língua estrangeira em itálico: `\textit{software}`. Siglas por extenso na primeira
  ocorrência, seguidas da sigla entre parênteses, e na lista de siglas.
- Números decimais com vírgula (0,05); unidades separadas do número por espaço fino ou `~` (5~kHz).
- Seja direto: uma ideia por parágrafo, frases curtas, sem adjetivos de propaganda.

## O que não vai no texto do PDF

- Texto provisório do modelo ("Texto do resumo...", "Nome do Curso"): substitua tudo antes da entrega.
  Use `\pendente{...}` (texto em vermelho) para marcar o que ainda falta e procure por `\pendente`
  antes de entregar.
- Nomes de pastas, arquivos, *scripts*, *notebooks* ou instruções para agentes de IA.
- Comentários do tipo "ver docs/..." visíveis no PDF.

## Compilação

- Depois de cada edição em `latex/`, rode `bash scripts/build-pdf.sh`. O script falha se houver erro
  ou referência/citação indefinida (aparecem como "??" ou como a chave em negrito no PDF).

## Sugestões de estilo (opcionais)

Preferências de quem criou o modelo; adote se fizer sentido para você e seu orientador.

- Evitar travessões (— e –) no meio das frases; usar vírgula, dois-pontos ou parênteses.
- Evitar "Neste capítulo, será apresentado..."; começar pelo conteúdo.
- Preferir números exatos a "significativamente", "muito", "bastante".

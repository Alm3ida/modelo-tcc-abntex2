---
name: revisar-texto-abnt
description: Revisa um capítulo ou trecho do TCC contra as regras de redação e de ABNT do modelo (citações, figuras, fonte, estrangeirismos, registro acadêmico, texto provisório). Use quando pedirem revisão, "checar ABNT", "revisar o capítulo" ou antes de enviar ao orientador.
---

# Revisar texto (ABNT e redação)

Leia `docs/regras-de-redacao.md` e depois percorra o trecho pedido (ou todos os `.tex` em
`latex/capitulos/`, `latex/pre-textuais/`, `latex/apendices/`, `latex/anexos/`) verificando:

1. **Texto provisório**: frases do modelo ("Texto do resumo...", "Nome do Curso", "Descreva..."),
   `\pendente{...}` restantes, campos de `latex/metadados.tex` não preenchidos.
2. **Figuras e tabelas**: cada `\label{fig:...}`/`\label{tab:...}` tem um `\ref` no texto **antes** do
   ambiente; `\caption` antes do conteúdo; `\fonte{}` em uma das formas permitidas, sem complementos.
3. **Citações**: afirmações de terceiros com `\cite`; citação direta com página; citações longas em
   `citacao`; toda chave existe em `bibliografia.bib` e as entradas têm `doi`/`url` quando existem.
4. **Linguagem**: estrangeirismos em `\textit{}`; siglas definidas na primeira ocorrência e presentes
   em `pre-textuais/siglas.tex`; decimais com vírgula; registro impessoal.
5. **Conteúdo indevido no PDF**: nomes de pastas, arquivos, *scripts*, instruções para agentes.
6. **Estrutura**: resumo em parágrafo único com objetivo, método, resultados e conclusão;
   palavras-chave em `metadados.tex`; objetivos específicos retomados nas considerações finais.

Saída: liste os problemas como `arquivo:linha: problema → correção sugerida`, do mais grave ao menos
grave. Só edite os arquivos se o usuário pedir; depois de editar, compile (skill `compilar-pdf`).
Não mude o conteúdo técnico nem os resultados: sinalize dúvidas para o autor.

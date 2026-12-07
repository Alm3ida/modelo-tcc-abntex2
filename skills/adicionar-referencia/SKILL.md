---
name: adicionar-referencia
description: Adiciona uma referência bibliográfica ao latex/bibliografia.bib no formato que o abntex2cite transforma em ABNT (NBR 6023) e a cita no texto. Use quando pedirem para citar um livro, artigo, norma, site ou dissertação, ou para corrigir uma referência.
---

# Adicionar referência

1. **Confirme os dados na fonte** (página do DOI, editora, catálogo). Não invente autor, ano,
   páginas ou DOI; se faltar algo, pergunte ou marque o trecho com `\pendente{}`.

2. **Escolha a chave**: `sobrenomeAno` em minúsculas (`silva2021`); normas como `NBR6023:2018`.
   Verifique que não existe outra entrada com a mesma chave.

3. **Entrada no `latex/bibliografia.bib`**, com `doi` e `url` sempre que existirem:

   ```bibtex
   @article{silva2021,
     author  = {Maria da Silva and João Souza},
     title   = {Título do artigo},
     journal = {Nome da Revista},
     volume  = {10},
     number  = {2},
     pages   = {1--15},
     year    = {2021},
     doi     = {10.xxxx/xxxxx},
     url     = {https://doi.org/10.xxxx/xxxxx}
   }

   @book{autor2020,
     author    = {Nome Sobrenome},
     title     = {Título do livro},
     subtitle  = {subtítulo},
     edition   = {2},
     address   = {Cidade},
     publisher = {Editora},
     year      = {2020}
   }

   @manual{NBR6023:2018,
     org          = {Associa{\c{c}}{\~a}o Brasileira de Normas T{\'e}cnicas},
     organization = {Associa{\c{c}}{\~a}o Brasileira de Normas T{\'e}cnicas},
     title        = {{NBR} 6023},
     subtitle     = {informação e documentação: referências: elaboração},
     address      = {Rio de Janeiro},
     year         = {2018}
   }

   @misc{site2024,
     author  = {Nome da Organização},
     title   = {Título da página},
     url     = {https://exemplo.org/pagina},
     urlaccessdate = {7 dez. 2026},
     year    = {2024}
   }
   ```

   Outros tipos úteis: `@inproceedings` (congresso: `booktitle`), `@mastersthesis`, `@phdthesis`
   (`school`).
   Nomes que o BibTeX põe em maiúsculas (autores, entidades) levam acentos em LaTeX
   (`Associa{\c{c}}{\~a}o`); senão saem como "ASSOCIAçãO". Siglas e nomes próprios no título entre
   chaves (`{NBR}`, `{Python}`) para não virarem minúsculas.

4. **Cite no texto**: `\cite{silva2021}` (entre parênteses) ou `\citeonline{silva2021}` (autor na frase);
   citação direta com página: `\cite[p.~12]{silva2021}`.

5. Compile (skill `compilar-pdf`): a referência só aparece na lista se for citada, e citações
   indefinidas fazem o script falhar. Confira a referência formatada em "REFERÊNCIAS" no PDF.

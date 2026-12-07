# Modelo de TCC em LaTeX (ABNT, abnTeX2)

Modelo para escrever TCC ou monografia em LaTeX, nas normas da ABNT, com a formatação da instituição
separada do texto. O primeiro perfil é o do **IFMA**; outras instituições entram como uma pasta nova
(veja [como adicionar uma instituição](docs/como-adicionar-instituicao.md)).

O que já vem pronto:

- capa, folha de rosto, ficha catalográfica provisória, folha de aprovação, dedicatória,
  agradecimentos, epígrafe, resumo, *abstract*, listas de ilustrações, tabelas, siglas e símbolos, sumário;
- cinco capítulos de exemplo com citação, equação, figura, tabela e algoritmo; referências;
  apêndice com listagem de código; anexo;
- *scripts* para instalar o TeX, compilar (com verificação de referências indefinidas) e gerar o PDF
  de alterações para o orientador (`latexdiff`);
- regras de redação e *skills* em Markdown que servem para qualquer agente de IA (ou para pessoas).

## Início rápido

1. Crie seu repositório a partir deste (botão **Use this template** no GitHub) ou clone e apague o
   histórico.
2. Instale o TeX (seção [Instalação](#instalação)).
3. Edite `latex/metadados.tex`: título, autor, orientador, campus, curso, banca, palavras-chave.
4. Compile:

   ```bash
   bash scripts/build-pdf.sh
   ```

   O PDF sai em `latex/main.pdf`.
5. Escreva nos arquivos de `latex/capitulos/` e `latex/pre-textuais/`, substituindo todo o texto de exemplo.

## Estrutura

```text
AGENTS.md                    instruções para agentes de IA (CLAUDE.md e GEMINI.md apontam para ele)
docs/
  regras-de-redacao.md       regras de ABNT e de escrita
  como-adicionar-instituicao.md
skills/<nome>/SKILL.md       procedimentos: compilar-pdf, inserir-figura-abnt, adicionar-referencia,
                             revisar-texto-abnt, diff-para-orientador
latex/
  main.tex                   documento principal: ordem dos elementos
  metadados.tex              dados do trabalho (o primeiro arquivo a editar)
  preambulo.tex              pacotes e configurações ABNT comuns a todas as instituições
  pre-textuais/              ficha, dedicatória, agradecimentos, epígrafe, resumo, abstract, siglas, símbolos
  capitulos/                 01-introducao.tex ... 05-conclusao.tex
  apendices/, anexos/
  tabelas/                   tabelas em .tex incluídas com \input (podem ser geradas por scripts)
  figures/                   figuras do autor (PDF de preferência, PNG como alternativa)
  figures/externas/          figuras adaptadas de terceiros
  bibliografia.bib
  instituicoes/
    ifma/perfil.tex          capa, folha de rosto, folha de aprovação e títulos do IFMA
    ifma/logo-ifma.png
scripts/
  build-pdf.sh               compila e verifica o log
  build-diff-pdf.sh          PDF com alterações marcadas desde uma versão do git
  install-tex.sh             macOS: instala BasicTeX + pacotes
  install-tex-packages.sh    instala os pacotes via tlmgr (TeX Live/BasicTeX)
```

## Instalação

### macOS

```bash
bash scripts/install-tex.sh     # BasicTeX via Homebrew + pacotes (pede a senha)
```

Ou instale o [MacTeX](https://tug.org/mactex/) completo, que já traz tudo.

### Linux (Debian/Ubuntu)

```bash
sudo apt install texlive-latex-extra texlive-publishers texlive-lang-portuguese \
  texlive-fonts-recommended texlive-science latexmk latexdiff
```

(`texlive-publishers` traz o abnTeX2; `texlive-science`, os pacotes de algoritmo.)
Em outras distribuições, instale o TeX Live e rode `bash scripts/install-tex-packages.sh`.

### Windows

Instale o [MiKTeX](https://miktex.org/) (permita a instalação automática de pacotes) e o
[Strawberry Perl](https://strawberryperl.com/) (necessário para o `latexmk`). Rode os *scripts* no
Git Bash ou WSL, ou compile pelo editor (TeXstudio, VS Code com LaTeX Workshop) usando
`latex/main.tex` como documento principal e a sequência pdflatex, bibtex, pdflatex, pdflatex.

### Overleaf

Compacte o **conteúdo** da pasta `latex/` em um `.zip` e use **New Project → Upload Project**.
Todos os caminhos são relativos a `latex/`, então o projeto compila sem ajustes; defina `main.tex`
como documento principal, se o Overleaf não detectar sozinho.

## Compilação

```bash
bash scripts/build-pdf.sh               # compila
CLEAN=1 bash scripts/build-pdf.sh       # do zero (sumário ou listas desatualizados)
OPEN_PDF=1 bash scripts/build-pdf.sh    # abre o PDF ao final
MAIN=outro bash scripts/build-pdf.sh    # compila latex/outro.tex
```

O *script* termina com erro se o log tiver erro de LaTeX ou referência/citação indefinida.

PDF para o orientador com as alterações desde a última entrega:

```bash
git tag v1-orientador                       # ao enviar uma versão
bash scripts/build-diff-pdf.sh v1-orientador  # depois: gera latex/_diff/diff.pdf
```

## Convenções

- Figuras geradas pelo autor em `latex/figures/` (PDF vetorial de preferência); figuras adaptadas de
  terceiros em `latex/figures/externas/`.
- Tabelas geradas por programa em `latex/tabelas/*.tex`, incluídas com `\input`; título, fonte e
  *label* ficam no capítulo.
- Fonte de figuras e tabelas: `Elaborado pelo autor (ano).` ou `Adaptado de Autor (ano).`
- `\pendente{texto}` marca em vermelho o que ainda falta escrever.
- Detalhes em [docs/regras-de-redacao.md](docs/regras-de-redacao.md).

## Uso com agentes de IA

As regras ficam em Markdown simples, sem configuração específica de ferramenta:

- `AGENTS.md` é lido por Codex, Cursor, Copilot, Gemini CLI e outros; `CLAUDE.md` e `GEMINI.md` só
  apontam para ele.
- `skills/*/SKILL.md` segue o formato *Agent Skills* (cabeçalho com `name` e `description`). Para expor
  as *skills* a uma ferramenta que as procura em outra pasta, crie um *link* simbólico local, por exemplo:

  ```bash
  mkdir -p .claude && ln -s ../skills .claude/skills      # Claude Code
  ```

  Ferramentas sem suporte a *skills* podem simplesmente ler o `SKILL.md` correspondente.

## Instituições

| Sigla | Perfil | Observações |
|-------|--------|-------------|
| IFMA | `latex/instituicoes/ifma/` | Capa sem logotipo por padrão (`\capacomlogotrue` em `metadados.tex` para mostrar) |

Para adicionar outra, veja [docs/como-adicionar-instituicao.md](docs/como-adicionar-instituicao.md).

## O que mudou em relação ao abnTeX2 padrão

Preâmbulo comum (`latex/preambulo.tex`):

- fonte Times no texto e na matemática (`txfonts`); legendas em `footnotesize` (`caption`);
- algoritmos com `algpseudocode` + `algorithm` em português ("Algoritmo", para, faça, enquanto, se,
  então, senão, devolve, função, até, fim) e laço `\ForEach`;
- listagens (`listings`) chamadas "Código", com correção de acentos do português (`literate`);
- marcadores do PDF numerados (`bookmark`), *links* pretos para impressão e propriedades do PDF
  (título, autor, assunto, palavras-chave) lidas de `metadados.tex`;
- `float`, `morefloats` e `\extrafloats{100}` para documentos com muitas figuras;
- recuo de parágrafo de 1,3 cm, 0,2 cm entre parágrafos, espaço menor após o título do capítulo;
- comandos `\pendente{}` (texto provisório em vermelho) e `\etapabox{}` (caixa de fluxograma).

Perfil do IFMA (`latex/instituicoes/ifma/perfil.tex`): capa e folha de rosto no padrão IFMA, linha
"Orientador:" na folha de rosto, folha de aprovação com data e banca vindas de `metadados.tex`,
títulos de capítulos e seções em negrito no tamanho do texto, subseções normais e subsubseções em itálico.

## Licença

- O repositório está sob a licença MIT ([LICENSE](LICENSE)), com as exceções abaixo.
- `latex/instituicoes/ifma/perfil.tex` deriva de uma classe distribuída sob a LaTeX Project Public
  License e continua sob a [LPPL 1.3c](https://www.latex-project.org/lppl/lppl-1-3c/). O cabeçalho
  original foi mantido, e logo abaixo dele há um bloco que identifica esta versão como modificada.
- O logotipo do IFMA (`latex/instituicoes/ifma/logo-ifma.png`) é marca da instituição. Ele fica fora de
  qualquer licença deste repositório e é usado só para identificar o perfil.
- O texto que cada estudante escreve com o modelo pertence a quem o escreve e não fica sob licença
  nenhuma deste repositório.

## Créditos

- [abnTeX2](https://www.abntex.net.br/): equipe abnTeX2, sob a LPPL.
- Classe original `ifma-abntex2`: customização do abnTeX2 para a Universidade Estadual do Maranhão
  (UEMA), mantida por Selmo Eduardo Rodrigues Junior (IFMA).
- Modelo organizado por Marcus Vinícius de Souza Almeida (IFMA, 2026) e Selmo Eduardo Rodrigues Junior (IFMA).

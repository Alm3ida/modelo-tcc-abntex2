# Como adicionar uma instituição

Cada instituição é uma pasta em `latex/instituicoes/<sigla>/` com um arquivo `perfil.tex`
(e, se quiser, o logotipo). O resto do modelo (preâmbulo ABNT, capítulos, scripts) é comum.

## O que fica no perfil

O `perfil.tex` é carregado com `\input` depois de `\documentclass{abntex2}`, do preâmbulo comum
e de `metadados.tex`. Ele redefine apenas o que muda entre instituições:

| Elemento | Comando redefinido |
|----------|--------------------|
| Capa | `\imprimircapa` |
| Folha de rosto | `\folhaderostocontent` |
| Folha de aprovação | `\folhadeaprovacao` |
| Fontes dos títulos | `\ABNTEXchapterfontsize`, `\ABNTEXsectionfontsize`, ... |
| Sumário | `\cftchapterfont`, `\cftsubsubsectionfont`, ... |
| Nomes ("REFERÊNCIAS", ...) | `\bibname`, `\apendicesname`, ... |
| Dados fixos | `\instituicaosigla`, `\instituicaonome`, `\instituicaologo` |

O que é do aluno (título, campus, curso, orientador, banca) continua em `metadados.tex`.

## Passo a passo

1. Copie o perfil do IFMA:

   ```bash
   cp -r latex/instituicoes/ifma latex/instituicoes/ufxx
   mv latex/instituicoes/ufxx/logo-ifma.png latex/instituicoes/ufxx/logo-ufxx.png   # ou apague
   ```

2. Em `latex/instituicoes/ufxx/perfil.tex`, troque `\instituicaosigla`, `\instituicaonome` e
   `\instituicaologo`, e ajuste capa, folha de rosto e folha de aprovação conforme o manual de
   normalização da instituição (ordem dos elementos, espaçamentos, logotipo, maiúsculas).
   Use `\providecommand` para os dados fixos: assim o aluno ainda pode sobrescrevê-los em `metadados.tex`.
3. Em `latex/metadados.tex`, mude `\newcommand{\perfilinstituicao}{ufxx}` e o bloco `\instituicao{...}`.
4. Compile (`bash scripts/build-pdf.sh`) e compare a capa, a folha de rosto e a folha de aprovação
   com o manual da instituição.
5. Se a instituição exigir algo que não é só capa e títulos (outra fonte, outras margens, numeração
   diferente), coloque no próprio `perfil.tex`. Só mexa em `latex/preambulo.tex` se a regra valer para
   todas as instituições.

## Cuidados

- Logotipos são marcas da instituição: confira se o uso no TCC é permitido e prefira a versão oficial.
- Se o perfil for derivado de outra classe ou modelo, mantenha a atribuição e a licença no cabeçalho.
- Para contribuir com o perfil de volta ao modelo, abra um *pull request* com a pasta nova e uma
  linha na tabela "Instituições" do `README.md`.

# Instruções para agentes

Este repositório é um modelo de TCC/monografia em LaTeX (abnTeX2, normas ABNT).
Vale para qualquer agente de código (Claude Code, Codex, Gemini, Copilot, Cursor) e para pessoas.

## Mapa

- `latex/main.tex`: documento principal (ordem dos elementos; raramente muda).
- `latex/metadados.tex`: título, autor, orientador, instituição, banca, palavras-chave.
- `latex/capitulos/`, `latex/pre-textuais/`, `latex/apendices/`, `latex/anexos/`: o texto.
- `latex/bibliografia.bib`: referências. `latex/figures/`: figuras. `latex/tabelas/`: tabelas em `.tex`.
- `latex/instituicoes/<sigla>/perfil.tex`: capa, folha de rosto e folha de aprovação da instituição.
- `docs/regras-de-redacao.md`: regras de escrita e de ABNT. **Leia antes de editar o texto.**
- `skills/*/SKILL.md`: procedimentos passo a passo (compilar, figura, referência, revisão, diff).

## Regras

1. Depois de qualquer edição em `latex/`, compile com `bash scripts/build-pdf.sh`.
   O script termina com erro se houver erro de LaTeX ou referência/citação indefinida; corrija antes de concluir.
2. Siga `docs/regras-de-redacao.md` (figuras e tabelas citadas antes, linha de fonte, itálico em estrangeirismos).
3. Nada de instruções para agentes, nomes de pastas, scripts ou notas internas dentro dos `.tex` do texto.
   Comentários `%` explicando o modelo são aceitáveis; texto visível no PDF, não.
4. Referência nova: entrada completa em `bibliografia.bib`, com `doi` e `url` quando existirem. Não invente referências.
5. Não altere `latex/instituicoes/` nem `latex/preambulo.tex` sem pedido explícito: mudam a formatação de todo o documento.
6. Não faça commit de arquivos gerados (PDF, `.aux`, `.log`); o `.gitignore` já cobre.

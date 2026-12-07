---
name: diff-para-orientador
description: Gera um PDF com as alterações marcadas (latexdiff) entre a versão enviada ao orientador e a atual. Use quando pedirem "PDF com as mudanças", "comparativo", "o que mudou desde a última versão" ou antes de reenviar o texto ao orientador.
---

# PDF de alterações para o orientador

1. **Marque cada versão entregue** com uma *tag* do git, logo depois de enviar:

   ```bash
   git tag v1-orientador
   ```

2. **Gere o comparativo** entre a *tag* e o texto atual (as alterações precisam estar salvas;
   não precisam estar em *commit*):

   ```bash
   bash scripts/build-diff-pdf.sh v1-orientador
   ```

   Aceita qualquer referência do git: *tag*, *branch* ou *commit* (`HEAD~3`).
   O PDF sai em `latex/_diff/diff.pdf`: inserções em verde sublinhado, remoções em vermelho riscado.

3. **Se falhar**, veja `latex/_diff/latexdiff.log` e `latex/_diff/build.log`. Causas comuns:
   - `latexdiff` não instalado (`tlmgr install latexdiff`, ou já vem no TeX Live completo/MacTeX);
   - a versão antiga não compilava;
   - marcação dentro de um ambiente complexo: acrescente o ambiente à lista `PICTUREENV` do script.

4. Confira o PDF antes de enviar: as alterações devem estar visíveis e o texto, legível.
   Envie também o PDF limpo (`latex/main.pdf`).

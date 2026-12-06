---
name: desenvolvimento-software
description: Oriente implementações, correções e refatorações neste GitHub Starter ou em projetos derivados, da identificação dos pontos de entrada à validação e ao relato para PR.
---

# Desenvolvimento de software

1. Identifique o resultado esperado, os pontos de entrada afetados e os comandos previstos no README ou nos manifestos. Confira as instruções do repositório antes de decidir o escopo. Para branches, commits e PRs, siga o [guia de contribuição](../../../.github/CONTRIBUTING.md).
2. Preserve contratos e dados de versões anteriores. Quando o comportamento puder falhar em etapas ou ser repetido, confira o estado que fica após a falha e a nova tentativa. Use as ferramentas e dependências existentes.
3. Reproduza a falha quando a tarefa for uma correção. Valide a mudança pelo ponto de entrada real. Rode os testes existentes e, conforme a stack, lint, typecheck ou build. Rode `sh scripts/validar-base.sh` quando a mudança afetar a estrutura herdada deste starter.
4. Revise o diff e relate arquivos, comandos e resultados. Registre migração ou reversão se houver impacto em dados, configuração ou contratos. Para um PR, preencha o [modelo do projeto](../../../.github/pull_request_template.md) com evidências que possam ser conferidas sem expor dados sensíveis.

# Política de segurança

## Como reportar uma vulnerabilidade

**Não abra issue pública** para vulnerabilidades nem publique credenciais, dados pessoais ou provas de exploração.

1. Em repositório público com reporte privado habilitado, use **Security → Report a vulnerability**.
2. Em um derivado privado, use o canal de segurança fornecido pelo mantenedor ao conceder acesso. O responsável pelo derivado deve substituir esta instrução por um canal privado validado antes de receber contribuições.

Para ativar o recurso: **Settings → Advanced Security → Private vulnerability reporting → Enable**.

## O que incluir no reporte

- Componente ou arquivo afetado e a versão, tag ou commit.
- Passos para reproduzir e o impacto observado.
- Sugestão de correção, quando houver.
- **Sem segredos reais.** Substitua valores sensíveis por exemplos fictícios.

## Escopo

Este repositório é um modelo de estrutura (documentação, scripts shell e workflows do GitHub Actions). São relevantes: workflows com permissões excessivas, injeção de comandos em scripts ou Actions, Actions não fixadas por SHA e vazamento de segredos em arquivos versionados. Vulnerabilidades de aplicações derivadas devem ser reportadas ao respectivo repositório.

## Resposta

No starter, a conta mantenedora `@eisandromc` recebe e faz a triagem dos reportes. O responsável confirma o recebimento, avalia a gravidade e coordena a correção e a divulgação. Em um derivado, identifique o responsável local antes de receber contribuições.

## Se um segredo for exposto

1. **Revogue ou rotacione** o valor imediatamente. Apagar o commit não basta.
2. Avalie histórico, forks, clones e logs de CI como incidente separado.
3. Retire o arquivo do índice com `git rm --cached -- CAMINHO` e ajuste o `.gitignore`.

## Versões suportadas

Recebe correções a **última versão publicada** do modelo (veja o `CHANGELOG.md`).

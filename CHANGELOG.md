# Changelog

Mudanças do modelo, impacto para derivados e passos de migração. Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/). Versionamento conforme [SemVer](https://semver.org/lang/pt-BR/): **patch** para correção compatível, **minor** para adição compatível e **major** para mudança que exige migração (por exemplo, renomear um check obrigatório).

Em um derivado, inicie aqui o histórico do projeto no primeiro PR de adoção e mantenha a origem registrada no `README.md`.

## [Não lançado]

### Adicionado

- Convenções do Git: `.gitignore` (com bloco de credenciais), `.gitattributes` e `.editorconfig`.
- Padrão Conventional Commits: `.gitmessage`, hook `commit-msg` e `scripts/validar-titulo-commit.sh`.
- CI `estrutura-git` (`validar-base.yml`) com Actions fixadas por SHA e `permissions: contents: read`.
- Formulários de issue, modelo de PR, `CONTRIBUTING.md`, `SECURITY.md`, `CODEOWNERS` e Dependabot para Actions.
- Rulesets importáveis `proteger-main` e `proteger-main-e-test` e guias `docs/adocao.md` e `docs/perfis.md`.
- Diagnóstico da estrutura, checklist de inicialização e prioridades em `MELHORIAS.MD`.
- Catálogo `.ia/AGENTES.md` e skill `desenvolvimento-software` como ponto de partida para agentes do projeto.

### Corrigido

- Adoção distingue o fluxo de branch única por squash das promoções por merge commit e orienta a preservar as branches permanentes.
- Validador cobre os arquivos-base de colaboração e segurança e o modo executável do hook.

### Impacto para derivados e migração

O starter está habilitado como template. Aplique Rulesets, Actions e segurança em cada derivado conforme [`docs/adocao.md`](docs/adocao.md). A publicação de `v1.0.0` foi adiada por decisão do mantenedor.

# github-starter

Repositório-modelo (GitHub Template Repository) com a base de versionamento, colaboração, revisão e verificação inicial para novos projetos. É agnóstico de linguagem: cada projeto acrescenta só a configuração da sua stack ([`docs/perfis.md`](docs/perfis.md)).

> A base está integrada em `main` e o template do GitHub está habilitado. A primeira release pública aguarda decisão de licença. Consulte os controles aplicados e as evidências em [`MELHORIAS.MD`](MELHORIAS.MD).

## O que vem na base

| Área | Arquivos |
| --- | --- |
| Convenções do Git | `.gitignore`, `.gitattributes`, `.editorconfig`, `.gitmessage` |
| Padrão de commits | `.githooks/commit-msg`, `scripts/validar-titulo-commit.sh` |
| Verificação | `scripts/validar-base.sh`, `.github/workflows/validar-base.yml` (check `estrutura-git`) |
| Colaboração | `.github/ISSUE_TEMPLATE/`, `.github/pull_request_template.md`, `.github/CONTRIBUTING.md`, `.github/CODEOWNERS` |
| Segurança | `.github/SECURITY.md`, `.github/dependabot.yml`, `.github/rulesets/` |
| Documentação | `docs/adocao.md`, `docs/perfis.md`, `CHANGELOG.md` |
| Agentes de desenvolvimento | [`.ia/AGENTES.md`](.ia/AGENTES.md) e skills em `.ia/skills/` |

## Requisitos

Git e shell POSIX (`sh`). Para o fluxo no GitHub: permissão para configurar Rulesets e Actions no repositório.

## Como adotar

1. Em **Use this template → Create a new repository**, mantenha **Include all branches** desmarcado.
2. Atualize o README, o `CHANGELOG.md`, o `.github/CODEOWNERS` e a política de segurança. Registre o commit de origem abaixo.
3. Acrescente o mínimo para rodar e testar a stack escolhida. Use [`docs/perfis.md`](docs/perfis.md) e o checklist de inicialização em [`MELHORIAS.MD`](MELHORIAS.MD).
4. Configure permissões, Rulesets, Actions e segurança e rode o PR piloto conforme [`docs/adocao.md`](docs/adocao.md).

Alternativa com a CLI:

```bash
gh repo create SUA-CONTA/novo-projeto --private --template SUA-CONTA/github-starter --clone
```

## Verificação

```bash
sh scripts/validar-base.sh
```

## Origem do modelo

Em um derivado, registre aqui a versão ou o commit de origem, conferido no conteúdo copiado.

- Modelo: `github-starter`
- Versão ou commit: _PENDENTE (a primeira versão aceita será `v1.0.0`)_

## Mais informações

- Contribuição e padrão de commits: [`.github/CONTRIBUTING.md`](.github/CONTRIBUTING.md)
- Segurança: [`.github/SECURITY.md`](.github/SECURITY.md)
- Perfis de stack: [`docs/perfis.md`](docs/perfis.md)
- Mudanças do modelo: [`CHANGELOG.md`](CHANGELOG.md)

## Licença

_Pendente de decisão do mantenedor. O repositório já é público. A adoção formal do modelo depende da definição dos termos de reutilização._

# Guia de contribuição

Este guia descreve o fluxo de trabalho do repositório. O resumo de adoção está em [`docs/adocao.md`](../docs/adocao.md) e a política de segurança em [`SECURITY.md`](SECURITY.md).

## Fluxo

1. Abra ou escolha uma **issue** (formulários de problema e melhoria).
2. Crie uma **branch curta** a partir de `develop` (ou de `main`, em derivados com uma única branch permanente).
3. Faça commits pequenos, no padrão da seção abaixo, e revise `git diff --cached` antes de cada commit.
4. Abra um **PR** com o título no mesmo padrão. Preencha o modelo (objetivo, alterações, validação, impacto, reversão). Use rascunho quando precisar de feedback antes.
5. Espere o check **`estrutura-git`** ficar verde e resolva as conversas.
6. Integre pelo método da tabela. Apague somente a branch temporária depois do merge.

### Nomes de branch

`feat/…`, `fix/…`, `docs/…`, `chore/…`, `ci/…`, `refactor/…`, `test/…` e `hotfix/…`, em minúsculas e com hífens. Exemplo: `docs/explicar-fluxo-publicacao`.

### Promoção entre branches

| Alteração | PR | Método |
| --- | --- | --- |
| Projeto com apenas `main` | `tipo/... → main` | **Squash merge** |
| Trabalho comum | `tipo/... → develop` | **Squash merge** |
| Homologação | `develop → test` | **Merge commit** |
| Publicação oficial | `test → main` | **Merge commit**, com checks verdes |
| Correção urgente | `hotfix/... → main` | Via PR; depois sincronize `main → test → develop` por PRs de merge |

Nunca faça push direto em `main` ou `test`. Não use squash nas promoções entre branches permanentes. Revise a lista de commits e o diff antes de promover.

## Padrão de commits e títulos de PR

Usamos **Conventional Commits 1.0.0**:

```text
tipo(escopo): descrição
tipo: descrição
tipo(escopo)!: descrição de mudança incompatível
```

- Tipo em minúsculas. Escopo opcional, com letras minúsculas, números, ponto, hífen ou sublinhado (`github`, `auth`, `api`, `deps`).
- Descrição com verbo no infinitivo, preferencialmente em português, até 72 caracteres, sem ponto final.
- Mudança incompatível: use `!` e documente a migração em `BREAKING CHANGE:` no corpo.
- Referencie a issue no corpo (`Refs #12`).

| Tipo | Uso | Exemplo |
| --- | --- | --- |
| `feat` | Adicionar capacidade | `feat(api): adicionar filtro por categoria` |
| `fix` | Corrigir comportamento | `fix(auth): impedir sessão expirada` |
| `docs` | Documentação | `docs(git): explicar o fluxo de publicação` |
| `style` | Formatação sem efeito funcional | `style(css): ajustar indentação do arquivo` |
| `refactor` | Reorganizar preservando comportamento | `refactor(api): extrair validação do pedido` |
| `perf` | Desempenho | `perf(db): reduzir consultas na listagem` |
| `test` | Testes | `test(api): cobrir resposta vazia` |
| `build` | Build ou empacotamento | `build(web): configurar saída da compilação` |
| `ci` | Workflows e verificações | `ci(github): validar título dos pull requests` |
| `chore` | Manutenção, governança, dependências | `chore(deps): atualizar actions/checkout` |
| `revert` | Reverter mudança integrada | `revert(api): desfazer alteração no filtro` |

Promoções: `chore(release): promover develop para test` e `chore(release): promover test para main`. Em PR criado pelo botão **Revert**, ajuste o título para o tipo `revert`.

O validador confere o **formato** da primeira linha. Clareza, idioma e tamanho são conferidos na revisão.

### Ativar a validação local (uma vez por clone)

```bash
git config --local core.hooksPath .githooks
git config --local commit.template .gitmessage
```

Se `git config --show-origin --get core.hooksPath` já indicar outro diretório de hooks, integre a lógica a ele. O CI valida o título do PR de qualquer forma.

## Verificação local

```bash
sh scripts/validar-base.sh
git diff --cached --check
```

## Segurança ao contribuir

- **Nunca** versione `.env`, chaves, certificados ou dados pessoais. Use `.env.example` com valores fictícios.
- Revise o diff procurando segredos antes de cada commit e de cada PR.
- Se expôs um segredo, **revogue-o primeiro** e siga [`SECURITY.md`](SECURITY.md).
- Ao adicionar uma GitHub Action, fixe-a pelo **SHA completo** do commit, com o número da versão em comentário, e declare `permissions` mínimas.
- Vulnerabilidades: reporte em privado, nunca por issue pública.

## Revisão

Quem revisa confere: objetivo claro, diff focado, validação descrita, ausência de segredos, impacto em derivados e passos de migração quando o padrão muda. Mudanças em `.github/`, `.githooks/`, `scripts/` e regras do Git passam pelos responsáveis do `CODEOWNERS`.

## Reversão

Abra um PR de reversão contra a branch afetada (botão **Revert** do PR original, quando adequado). A reversão de um merge preserva a ancestralidade, então planeje a republicação por um novo PR.

# Perfis de stack

Complementos que cada projeto acrescenta à base. A base é agnóstica; copie só o que o seu projeto usa. Os perfis refletem as stacks dos projetos existentes: Node/Next.js, Vite+TypeScript com Playwright, monorepo NestJS com PostgreSQL, Python e site estático.

> Ao fixar Actions, resolva o SHA completo de cada release antes de commitar (veja `docs/adocao.md`, seção 7). Os trechos abaixo usam `SHA_COMPLETO` como marcador e **não** funcionam sem essa troca.

## Regras comuns a todos os perfis

- Rastreie o **lockfile** do gerenciador adotado (`package-lock.json`, `composer.lock`, lockfile Python).
- Versione `.env.example` apenas com valores fictícios ou vazios. Nunca `.env` real.
- Rastreie migrações, manifestos e fixtures sintéticas. Evite ignorar `*.sql` em projetos com migrações.
- Habilite o ecossistema correspondente no `.github/dependabot.yml` quando existir o manifesto.

## Documentação ou materiais de aula

- **Arquivos:** pastas de conteúdo, exemplos e fonte editável. Decida se versões renderizadas ficam no Git ou nos artefatos de release.
- **Ignore:** saída gerada, só se houver build.
- **CI:** conferir links e consistência de Markdown, se fizer parte do aceite.

## Site estático (HTML/CSS/JS)

- **Ignore:** `dist/` só quando houver build.
- **CI:** conferir links locais e testar navegação.

## Node.js, TypeScript, React e Next.js

```gitignore
node_modules/
dist/
build/
.next/
out/
coverage/
test-results/
playwright-report/
*.tsbuildinfo
npm-debug.log*
```

```yaml
# .github/dependabot.yml (acrescentar em updates:)
  - package-ecosystem: npm
    directory: "/"
    schedule:
      interval: weekly
    commit-message:
      prefix: "chore(deps)"
```

```yaml
# Job de CI (instalação via lockfile, lint, testes e build)
  node:
    runs-on: ubuntu-latest
    timeout-minutes: 15
    steps:
      - uses: actions/checkout@SHA_COMPLETO # vX.Y.Z
        with:
          persist-credentials: false
      - uses: actions/setup-node@SHA_COMPLETO # vX.Y.Z
        with:
          node-version: 22
          cache: npm
      - run: npm ci
      - run: npm run lint
      - run: npm test
      - run: npm run build
```

Use os scripts que o projeto já tem (`typecheck`, `format:check`, `test:coverage`, `e2e`). Para Playwright, instale os navegadores com `npx playwright install --with-deps` e publique `playwright-report/` como artefato em caso de falha.

## Monorepo (npm Workspaces) com PostgreSQL

- **Declare** gerenciador, caminhos dos componentes e responsáveis. Mantenha o lockfile da raiz.
- **Ignore:** `.cache/`, `var/` e dados locais do banco; versione as **migrações** e seeds sintéticos.
- **CI:** um job por componente e uma checagem agregada executada em toda PR, se for obrigatória. Evite filtro de caminhos nos checks obrigatórios.
- **Dependabot:** `directory: "/"` com `npm`, e entradas adicionais por pasta que tenha manifesto próprio.

## Python

```gitignore
.venv/
__pycache__/
*.py[cod]
.pytest_cache/
.ruff_cache/
.mypy_cache/
htmlcov/
.coverage
```

```yaml
# .github/dependabot.yml
  - package-ecosystem: pip
    directory: "/"
    schedule:
      interval: weekly
    commit-message:
      prefix: "chore(deps)"
```

**CI:** versão do Python definida pelo projeto (`actions/setup-python`), `pip install -r requirements.txt`, testes e lint. Fixe as dependências com versões exatas ou lockfile.

## PHP e banco de dados

- **Ignore:** `vendor/` quando o Composer o recompõe, e diretórios de cache.
- **Rastreie:** `composer.json`, `composer.lock`, migrations e scripts SQL didáticos. Use dados de exemplo sintéticos.
- **CI:** verificação de sintaxe PHP (`php -l`), testes e banco isolado quando necessário. Dependabot: `package-ecosystem: composer`.

## Docker

```gitignore
# .dockerignore (arquivo próprio, não o .gitignore)
node_modules
.git
.env
.env.*
!.env.example
```

```yaml
# .github/dependabot.yml
  - package-ecosystem: docker
    directory: "/"
    schedule:
      interval: weekly
    commit-message:
      prefix: "chore(deps)"
```

Não coloque segredos em `ARG`, `ENV` ou camadas da imagem. Use Secrets do build.

## Análise de código (CodeQL)

Para JavaScript/TypeScript, Python e outras linguagens suportadas, acrescente um workflow `.github/workflows/codeql.yml` com `github/codeql-action/init` e `analyze` (fixados por SHA), gatilhos `pull_request` para `main` e `test` e agendamento semanal, com `permissions: security-events: write` e `contents: read`. Confirme a disponibilidade para repositórios privados no seu plano antes de tornar o check obrigatório.

## Recursos sob demanda

GitHub Pages (documentação), Codespaces com `.devcontainer/`, GitHub Projects (coordenação), Environments (deploys com aprovação) e workflows reutilizáveis com `workflow_call` quando vários repositórios executarem o mesmo processo. Inclua `.github/release.yml` ao adotar notas de release geradas por rótulos.

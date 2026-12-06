# Melhorias do GitHub Starter

Auditoria de 06/12/2026 do repositório `eisandromc/github-starter` e da estrutura preparada no workspace. O objetivo é permitir que um projeto comece com colaboração, revisão e CI desde o primeiro PR, com a configuração de execução adequada à sua stack.

## Estado anterior à adoção

| Área | Workspace | GitHub |
| --- | --- | --- |
| Branches | Trabalho em `chore/estrutura-github` | `main` é a padrão. `main`, `develop`, `test` e `chore/estrutura` ainda estão no commit inicial `7400d88`. |
| Template e release | Guia de adoção, README e changelog preparados | Repositório público, opção **Template repository** desativada e sem tags ou releases. |
| Colaboração | Modelos de issue e PR, guia de contribuição e `CODEOWNERS` | Issues habilitadas. A estrutura ainda precisa chegar à branch padrão. |
| CI e dependências | Check `estrutura-git`, hook de commit, Dependabot e checkout fixado por SHA | Nenhum workflow registrado. O check ainda precisa rodar em PR e ser exigido pelas proteções. |
| Proteção | JSONs importáveis para branch única ou promoção | Nenhum ruleset retornado pela API pública. Merge commit, squash e rebase estão habilitados. |
| Segurança | Política publicada após integração da base e definição do canal | Reporte privado desativado. Permissões efetivas de Actions, Dependabot, secret scanning e proteção clássica precisam de conferência em Settings. |
| Licença | Decisão pendente | A branch padrão ainda contém somente o README inicial. |

As observações da coluna GitHub vêm de consultas de leitura ao remoto e à API. [Repositório](https://github.com/eisandromc/github-starter) · [Metadados públicos](https://api.github.com/repos/eisandromc/github-starter) · [Rulesets públicos](https://api.github.com/repos/eisandromc/github-starter/rulesets) · [Workflows](https://api.github.com/repos/eisandromc/github-starter/actions/workflows) · [Reporte privado](https://api.github.com/repos/eisandromc/github-starter/private-vulnerability-reporting)

## Estrutura integrada

- Preparado o ruleset de branch única com squash, PR obrigatório, conversas resolvidas e bloqueio de exclusão e force push. O perfil de promoção usa merge commit nas chegadas a `test` e `main`.
- Corrigidas as orientações de bootstrap e merge. Derivados com promoção criam as branches a partir do mesmo `main` e mantêm a exclusão automática de branches desligada para preservar `develop` e `test`. [Templates](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template) · [Exclusão automática](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-the-automatic-deletion-of-branches)
- Ampliado o check local para cobrir changelog, formulários, política de segurança, guia de contribuição, responsáveis, Dependabot e modo executável do hook no índice do Git.
- Ajustados o guia e a política de segurança para identificar a necessidade de um canal alternativo em derivados privados. [Reporte privado no GitHub](https://docs.github.com/en/code-security/how-tos/report-and-fix-vulnerabilities/configure-vulnerability-reporting/configure-for-a-repository)

## P0 · Concluir a adoção no GitHub

Esta é a ordem de configuração e os critérios para repetir a adoção. O [`guia de adoção`](docs/adocao.md) detalha os casos de teste.

| Ordem | Ação | Critério de aceite |
| --- | --- | --- |
| 1 | **General → Pull Requests**. Neste repositório, habilitar squash e merge commit, desabilitar rebase e exclusão automática e usar o título do PR como mensagem padrão do squash. | PR de trabalho entra em `develop` por squash. Promoções entram em `test` e `main` por merge commit e preservam as branches. |
| 2 | **Rules → Rulesets**. Importar [`proteger-main-e-test.json`](.github/rulesets/proteger-main-e-test.json) no starter. Em derivados com apenas `main`, importar [`proteger-main.json`](.github/rulesets/proteger-main.json). Conferir regras herdadas, plano e bypass. | Regras ativas, com zero aprovações no modo solo ou um revisor elegível no modo equipe. PR exigido, conversas resolvidas, exclusão e force push bloqueados nas branches-alvo. |
| 3 | **Actions → General**. Permitir o workflow e a Action fixada, definir permissão padrão de leitura, manter criação e aprovação de PR por Actions desabilitadas e revisar aprovação para contribuições externas. | O checkout funciona com `contents: read` e o workflow roda em PR sem depender de segredos. |
| 4 | Integrar a branch local por PR para `develop` e promover para `test` e `main`. Conferir os commits das branches e o conteúdo da branch padrão ao final. | Os arquivos revisados aparecem em `main` e o workflow é registrado pelo GitHub. |
| 5 | Rodar PR com `estrutura-git` e, após o primeiro sucesso, torná-lo obrigatório com origem **GitHub Actions**, se disponível. | Check verde libera o merge quando as demais condições estão atendidas. Check vermelho impede merge. |
| 6 | **Security / Advanced Security**. Ativar reporte privado no starter público e designar responsável. Verificar dependency graph, Dependabot alerts e security updates, secret scanning e push protection de acordo com o plano. Definir o canal dos derivados privados. | Cada controle tem estado confirmado. O canal de reporte está disponível, testado e documentado no `SECURITY.md`. |
| 7 | Aprovar os termos de reutilização e adicionar a licença decidida pelo mantenedor. Conferir escrita de `CODEOWNERS`, acesso de colaboradores e convenções de triagem. | README, licença e responsáveis refletem as decisões aprovadas. |
| 8 | Habilitar **Template repository** em **General** e criar um derivado piloto a partir da branch padrão. Repetir a configuração aplicável no destino. | O derivado funciona em clone limpo. Issue e PR carregam os modelos, o check executa e a proteção rejeita push de mudança sem PR no repositório de teste. |
| 9 | Após o piloto, publicar `v1.0.0` a partir do commit aceito em `main` e registrar como os derivados identificam sua origem. | Tag, release e changelog apontam para o commit validado e documentam a adoção. |

Em 06/12/2026, o mantenedor decidiu manter o repositório sem licença e adiar a release pública. A tag estável `v1.0.0` fica pendente dessa decisão. Registre a evidência do piloto pelo commit de origem mesmo antes da primeira release.

Em derivados privados, confirme o plano antes de adotar o fluxo. Use proteção clássica se for a opção disponível e registre o que ela consegue impor. Preserve a execução do check obrigatório em todo PR para as branches protegidas e dê a ele um nome exclusivo. [Rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets) · [Checks obrigatórios](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks) · [Licenciamento](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository)

### Aplicação em 06/12/2026

| P0 | Resultado confirmado |
| --- | --- |
| 1 · Merge | Squash e merge commit habilitados no starter. Rebase e exclusão automática desabilitados. O squash usa o título do PR. [Configuração do repositório](https://github.com/eisandromc/github-starter/settings) |
| 2 e 5 · Proteção | O ruleset `28893832` está ativo em `main` e `test`, com PR e conversas resolvidas, bloqueios de force push e exclusão, sem atores de bypass. Exige `estrutura-git` da integração GitHub Actions. [Rulesets](https://github.com/eisandromc/github-starter/rules) |
| 3 · Actions | Token padrão de leitura, criação e aprovação de PR por Actions desabilitadas e aprovação exigida para execução de PRs de forks de colaboradores externos. Apenas `actions/checkout` está na lista de Actions externas permitidas e seu SHA completo é obrigatório. [Configuração do Actions](https://github.com/eisandromc/github-starter/settings/actions) |
| 4 · Integração | PR de trabalho integrado por squash em `develop`. Promoções para `test` e `main` por merge commit, com as branches permanentes preservadas. O primeiro ciclo levou a base ao commit `24c7539` em `main`. [PR #1](https://github.com/eisandromc/github-starter/pull/1) · [PR #2](https://github.com/eisandromc/github-starter/pull/2) · [PR #3](https://github.com/eisandromc/github-starter/pull/3) |
| 6 · Segurança | Reporte privado, alertas e atualizações de segurança do Dependabot, secret scanning e push protection ativos no starter. Dependency Graph respondeu via SBOM. `@eisandromc` é o responsável pela triagem. Cada derivado privado define seu canal com o próprio mantenedor. [Política de segurança](.github/SECURITY.md) |
| 7 · Governança | GitHub confirmou `CODEOWNERS` sem erros, acesso administrativo do mantenedor e rótulos `bug`, `enhancement` e `documentation`. A licença foi adiada pelo mantenedor. |
| 8 · Template e piloto | Template habilitado. Derivado privado criado com apenas `main` e árvore idêntica ao commit `24c753993e0927b6e3a003acb37faf03ce25af51`. O ruleset de branch única está ativo no piloto. [Piloto privado](https://github.com/eisandromc/github-starter-piloto-p0) |
| 9 · Versão | Tag estável e release pública `v1.0.0` adiadas pelo mantenedor. A origem do piloto foi registrada pelo SHA do starter. |

### Evidência do piloto

- `sh scripts/validar-base.sh` passou no clone limpo do derivado. O GitHub identificou o template de PR no perfil da comunidade. Os dois formulários estavam na branch padrão, com dois campos obrigatórios cada, e `CODEOWNERS` estava sem erros. A abertura interativa dos formulários e o preenchimento automático do corpo do PR ficaram sem validação devido à indisponibilidade do acesso ao navegador.
- Um commit novo sem PR foi recusado com `GH013` e o SHA de `main` ficou intacto. No ensaio anterior, o GitHub aceitou uma atualização já associada a um PR com CI verde e registrou esse PR como integrado. O guia agora especifica um commit sem PR para verificar a exigência de revisão. [Regras de PR](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets)
- O PR do piloto ficou bloqueado quando o título era inválido e quando faltava um formulário obrigatório. Após a correção do título e a restauração do arquivo, o check voltou a passar. O squash preservou o título válido e resultou no commit `a7ea20d`. [PR do piloto](https://github.com/eisandromc/github-starter-piloto-p0/pull/2) · [Título inválido](https://github.com/eisandromc/github-starter-piloto-p0/actions/runs/47713192273) · [Título corrigido](https://github.com/eisandromc/github-starter-piloto-p0/actions/runs/47713212644) · [Formulário ausente](https://github.com/eisandromc/github-starter-piloto-p0/actions/runs/47713236475) · [Formulário restaurado](https://github.com/eisandromc/github-starter-piloto-p0/actions/runs/47713265851)
- O piloto privado tem Dependabot e Dependency Graph ativos. A recepção de um reporte privado real ficou fora do ensaio, e cada mantenedor precisa validar o canal que escolher para seu derivado privado.

## P1 · Inicializar cada projeto

- [ ] Escolher proprietário, visibilidade, responsáveis e perfil de branches. Para projeto novo, gerar a partir da branch padrão do modelo. Para projeto com histórico, incorporar os arquivos por PR e preservar os existentes. Para código local ainda sem remoto, criar o destino vazio para receber o histórico local. [Criar um repositório](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository)
- [ ] Atualizar README com objetivo, pré-requisitos e comandos reais de instalação, execução e validação. Registrar o commit do starter, iniciar o changelog do projeto e revisar `CODEOWNERS` e `SECURITY.md`.
- [ ] Criar ponto de entrada, pastas de código e testes conforme a stack. Versionar manifesto, lockfile quando aplicável, configuração de ferramenta e migrações. Manter variáveis locais no ambiente e publicar somente exemplos com valores fictícios quando forem necessários.
- [ ] Validar em clone limpo. Executar a base e os checks aplicáveis à stack e tornar os checks obrigatórios depois de comprová-los em PR.
- [ ] Configurar Dependabot para os manifestos presentes. Em fluxo de promoção, avaliar `target-branch: develop` para atualizações de versão. Atualizações de segurança são abertas na branch padrão. Se uma correção de segurança entrar primeiro em `main`, sincronize as branches pelo fluxo de hotfix. [Opções do Dependabot](https://docs.github.com/en/code-security/reference/supply-chain-security/dependabot-options-reference)
- [ ] Conferir visibilidade de Issues, rótulos usados, permissões do time e canal de segurança. Em projeto público com contribuições externas recorrentes, incluir suporte e código de conduta com responsável pelo atendimento.

| Tipo de projeto | Mínimo para o primeiro PR |
| --- | --- |
| Documentação, aula ou site estático | Conteúdo inicial, instruções de visualização e verificação dos links locais. Acrescentar build quando o projeto usar um gerador. |
| Node.js, Vite ou Next.js | Manifesto, lockfile, versão do runtime, ponto de entrada e scripts de instalação, lint, teste e build que correspondam ao projeto. |
| Python ou PHP | Dependências declaradas, versão do runtime, comando de execução e verificação de sintaxe, lint ou testes conforme as ferramentas escolhidas. |
| API, monorepo ou aplicação com banco | Instruções por componente, migrações versionadas, dados de teste sintéticos, bootstrap do banco de teste e check agregado quando houver múltiplos componentes. |

Os exemplos de CI e Dependabot estão em [`docs/perfis.md`](docs/perfis.md). Os marcadores de SHA nos exemplos de Actions precisam ser resolvidos antes de copiar os trechos para um workflow.

## P2 · Ampliar conforme a operação

- Para equipes que mantêm vários derivados, definir como avisar sobre novas versões do starter, registrar a origem e distribuir mudanças por PR. Avaliar workflows reutilizáveis e um verificador de adoção quando os passos se repetirem.
- Para projetos que publicam artefatos, configurar notas de release, política de tags e retenção. Para projetos com deploy, configurar ambientes, aprovações e credenciais por ambiente quando aplicável.
- Para aplicações com dependências e superfícies de entrada, avaliar análise de código e revisão de dependências conforme as linguagens e o plano. Em projetos que adotarem merge queue, habilitar `merge_group` nos workflows obrigatórios antes de ligar a fila. [Checks em merge queue](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks)

## Evidência de validação local

- `sh scripts/validar-base.sh` passou em clone limpo criado a partir de uma cópia isolada. A remoção temporária de um formulário e a alteração do modo do hook foram rejeitadas. O hook aceitou um commit no padrão e bloqueou um com título inválido.
- `sh -n`, `actionlint` v1.7.11, leitura do YAML com Ruby, verificações de JSON com `jq`, links internos e `git diff --check` passaram. O SHA de `actions/checkout` foi conferido com a tag `v7.0.1`.
- O catálogo e a skill em `.ia` passaram na verificação de links internos e no validador oficial de formato `quick_validate.py`.

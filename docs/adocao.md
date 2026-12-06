# Adoção do modelo

Ordem de configuração, checklist de Settings, matriz solo/equipe e roteiro do piloto. As tabelas servem como checklist em um novo destino. O estado do starter está em [`MELHORIAS.MD`](../MELHORIAS.MD). Use **BLOQUEADO** para dependência identificada e **ATIVO** depois de confirmar o controle no GitHub.

## 1. Decisões iniciais

| Decisão | Valor padrão | Registro |
| --- | --- | --- |
| Proprietário | Conta ou organização responsável pelo padrão | PENDENTE |
| Visibilidade | Piloto privado se o plano oferecer as proteções previstas | PENDENTE |
| Licença | Aprovar os termos de reutilização antes da release do modelo público | PENDENTE |
| Perfil de branches | `develop → test → main` ou apenas `main` | PENDENTE |
| Canal de segurança | Reporte privado do GitHub, com alternativa validada | PENDENTE |

## 2. Ordem de configuração

1. Confirme `main` como branch padrão. Em um derivado com promoção, crie `develop` e `test` a partir do mesmo `main`. Mantenha **Include all branches** desmarcado ao gerar o derivado, pois as branches copiadas pelo template têm históricos independentes. [Criação a partir de um template](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)
2. Configure os métodos de merge conforme o perfil e importe o ruleset correspondente (seções 3 e 4).
3. Para integrar a estrutura neste repositório, abra `chore/estrutura-github → develop` por squash e promova `develop → test → main` por merge commit. Em projetos com apenas `main`, use squash no PR de adoção. Se o workflow ainda não estiver presente na branch-base, confirme sua execução no PR ou em um PR piloto subsequente.
4. Quando `estrutura-git` aparecer com sucesso em PR, configure-o como check obrigatório e confirme os controles de segurança e acesso (seções 3 e 4).
5. No repositório que fornece o modelo, habilite **Settings → General → Template repository**. Gere o derivado piloto, aplique nele as configurações do perfil e registre as evidências (seção 6).
6. Após aceitar o piloto e aprovar a licença, publique `v1.0.0` a partir do commit aprovado em `main` do modelo.

## 3. Ruleset de branches

| Perfil | Ruleset a importar | Integração |
| --- | --- | --- |
| Branch única | [`proteger-main.json`](../.github/rulesets/proteger-main.json) | Squash na branch padrão `main` |
| Promoção | [`proteger-main-e-test.json`](../.github/rulesets/proteger-main-e-test.json) | Squash de trabalho em `develop`, merge commit ao integrar em `test` ou `main` |

Importe somente o ruleset do perfil adotado. Ambos exigem PR e conversas resolvidas, descartam aprovações obsoletas, bloqueiam force push e exclusão e vêm com lista de bypass vazia.

**Importar:** Settings → Rulesets → New ruleset → **Import a ruleset** → escolha o JSON. Revise branches-alvo, lista de bypass e origem dos checks, e confirme que o enforcement está **Active**. Em organização, confira também regras herdadas.

**Depois da importação**, em Settings → Rulesets:

- Adicione **Require status checks to pass** com `estrutura-git` após o primeiro sucesso em PR. Selecione **GitHub Actions** como origem quando disponível. Preserve o nome do job e a execução em todo PR para uma branch protegida.
- No perfil de promoção, mantenha **Require linear history** e **Restrict updates** desmarcados. As promoções usam merge commit.

Se somente a proteção clássica estiver disponível, use **Settings → Branches** para as branches do perfil. Exija PR, conversas resolvidas e **Do not allow bypassing the above settings**. Preserve os bloqueios de force push e exclusão e adicione o check após o primeiro sucesso. No fluxo de promoção, confira manualmente o método de merge, já que as opções gerais precisam incluir squash e merge commit. Se o plano não oferecer a proteção, registre **BLOQUEADO** com o motivo. [Rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets) · [Proteção clássica](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)

## 4. Checklist de Settings

| Recurso | Solo | Equipe com revisores | Estado |
| --- | --- | --- | --- |
| Ruleset do perfil | PR obrigatório, 0 aprovações | PR, 1 aprovação, conversas resolvidas, revisão de Code Owners | PENDENTE |
| Check obrigatório | `estrutura-git` | `estrutura-git` | PENDENTE |
| Merge | **Settings → General:** branch única usa squash e pode apagar automaticamente a branch de trabalho. Promoção usa squash e merge commit com exclusão automática desativada para preservar `develop` e `test`. Desabilite rebase em ambos. | Igual | PENDENTE |
| Mensagem do squash | **Pull request title** | **Pull request title and description** | PENDENTE |
| Actions | **Settings → Actions → General:** permitir Actions necessárias, incluindo `actions/checkout` no SHA fixado. Definir token padrão como leitura e manter desativada a opção de Actions criarem ou aprovarem PRs. Exigir aprovação de execuções externas quando disponível. | Aplicar políticas da organização | PENDENTE |
| Segredos | Nenhum até um projeto precisar; valores só em **Secrets** | Limitar por ambiente; aprovação de produção | PENDENTE |
| Dependabot | Ativar **Dependabot alerts** e **security updates**; `dependabot.yml` já cobre as Actions | Igual | PENDENTE |
| Secret scanning | Ativar **Secret scanning** e **Push protection**, se disponíveis no plano | Igual | PENDENTE |
| Reporte privado | Habilitar **Private vulnerability reporting** em público. Em privado, publicar canal alternativo validado no `SECURITY.md`. | Igual, com responsável de triagem | PENDENTE |
| Rótulos | `bug`, `enhancement`, `documentation` se forem usados | Mais triagem e Projects | PENDENTE |
| Tags | Release só a partir de `main` | Proteção de tags `v*` | PENDENTE |
| Acessos | Só o mantenedor e contas autorizadas | Times por função; administração restrita | PENDENTE |

A disponibilidade varia com a visibilidade, o plano e as políticas da organização. Confira cada controle no destino, mesmo que a organização já o forneça.

## 5. Matriz solo e equipe

- **Solo:** mantenha **0 aprovações**, pois o autor não pode aprovar seu próprio PR. As branches protegidas exigem PR e check verde. Force push, exclusão e push de mudanças sem PR são bloqueados.
- **Equipe:** suba para 1 aprovação e exija revisão de Code Owners. Cadastre no `CODEOWNERS` um time visível com acesso de escrita ou mantenedores elegíveis. Confirme que há um revisor elegível além do autor.

## 6. Roteiro e evidências do piloto

| Verificação | Resultado a registrar |
| --- | --- |
| Geração | Derivado com os arquivos esperados, branch `main` e origem registrada |
| Git local | `sh scripts/validar-base.sh` passa em cópia limpa; `git check-ignore -v --no-index -- .env.local` mostra a regra; `git check-attr eol -- exemplo.sh exemplo.bat` retorna LF e CRLF |
| Issues e PRs | Formulários validam campos obrigatórios; o corpo do PR vem do modelo |
| CI com sucesso e falha | PR passa com a base íntegra; remover um arquivo essencial em commit separado faz falhar; restaurar volta a passar |
| Commits locais | Com o hook ativo, `ajustes diversos` é rejeitado e `chore(git): testar regra de commits` é aceito |
| Título do PR e squash | Título fora do padrão falha em `estrutura-git`; editar só o título reexecuta o check; o commit de squash conserva o título |
| Push sem PR | No derivado descartável, faça a tentativa com um commit novo e inofensivo que ainda não foi associado a um PR, usando uma conta com escrita sem bypass. Confirme rejeição e SHA remoto intacto em `main` e, no perfil de promoção, em `test`. |
| Integração | Branch única integra em `main` por squash. Promoção usa merge commit em `develop → test → main` e preserva as branches permanentes. Check falho ou conversa pendente impede o merge. |
| Configuração efetiva | Confira branches-alvo do perfil, force push e exclusão bloqueados e bypass vazio. |
| Segurança | Responsável e canal privado identificados; recursos observados, habilitados ou bloqueados pelo plano |
| Entrega | Release inicial com mudanças, versão, commit e passos de adoção |

Registre a URL do piloto, os links dos PRs e das execuções de CI, o commit de origem e a mensagem de rejeição de cada teste.

## 7. Boas práticas de Actions

- Fixe Actions de terceiros pelo **SHA completo** com a versão em comentário. Para resolver: `git ls-remote --tags https://github.com/OWNER/REPO 'refs/tags/vX.Y.Z*'` (se houver linha `^{}`, use o SHA dela).
- Declare `permissions` mínimas por workflow e use `persist-credentials: false` no checkout.
- Nunca interpole `${{ github.event.* }}` direto em `run:`. Passe por `env:`, como o workflow base faz com o título do PR.
- Não dê segredos a workflows acionados por PRs de forks.
- Para usar merge queue com `estrutura-git`, habilite antes o gatilho `merge_group` no workflow.

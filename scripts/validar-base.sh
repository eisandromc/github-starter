#!/bin/sh
set -eu

falhar() {
  printf '%s\n' "$1" >&2
  exit 1
}

for arquivo in README.md CHANGELOG.md .gitignore .gitattributes .editorconfig .gitmessage \
  .github/CODEOWNERS .github/CONTRIBUTING.md .github/SECURITY.md .github/dependabot.yml \
  .github/ISSUE_TEMPLATE/bug.yml .github/ISSUE_TEMPLATE/melhoria.yml \
  .github/ISSUE_TEMPLATE/config.yml .github/pull_request_template.md .github/workflows/validar-base.yml \
  .githooks/commit-msg scripts/validar-base.sh scripts/validar-titulo-commit.sh
do
  test -s "$arquivo" || falhar "Arquivo obrigatório ausente ou vazio: $arquivo"
  git ls-files --error-unmatch -- "$arquivo" >/dev/null
done

case "$(git ls-files --stage -- .githooks/commit-msg)" in
  '100755 '*) ;;
  *) falhar 'O hook commit-msg deve ser versionado como executável.' ;;
esac

for arquivo in .env app/.env.local
do
  git check-ignore --quiet --no-index -- "$arquivo" ||
    falhar "O Git deveria ignorar: $arquivo"
done

for arquivo in .env.example app/.env.staging.example
do
  if git check-ignore --quiet --no-index -- "$arquivo"; then
    falhar "O Git deveria permitir o versionamento de: $arquivo"
  else
    status=$?
    test "$status" -eq 1 || exit "$status"
  fi
done

test "$(git check-attr eol -- exemplo.sh)" = 'exemplo.sh: eol: lf' ||
  falhar 'Scripts shell devem usar LF.'

test "$(git check-attr eol -- exemplo.bat)" = 'exemplo.bat: eol: crlf' ||
  falhar 'Scripts de lote Windows devem usar CRLF no checkout.'

printf '%s\n' 'Estrutura e regras do Git verificadas.'

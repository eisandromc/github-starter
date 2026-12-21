#!/bin/sh
set -eu

falhar() {
  printf '%s\n' "$1" >&2
  exit 1
}

uso() {
  printf '%s\n' 'Uso: sh scripts/bootstrap.sh [--ativar-hook | --sem-hook]'
}

case "$#:${1-}" in
  0:) modo_hook=perguntar ;;
  1:--ativar-hook) modo_hook=ativar ;;
  1:--sem-hook) modo_hook=ignorar ;;
  1:--help | 1:-h) uso; exit 0 ;;
  *) uso >&2; exit 2 ;;
esac

for comando in git sh dirname sed grep
do
  command -v "$comando" >/dev/null 2>&1 || falhar "Pré-requisito ausente: $comando."
done

raiz=$(CDPATH= cd -P "$(dirname "$0")/.." && pwd -P) ||
  falhar 'Não foi possível localizar a raiz do projeto.'
cd "$raiz"
raiz_git=$(git rev-parse --show-toplevel 2>/dev/null) ||
  falhar 'Execute o bootstrap a partir de um clone Git do projeto.'
raiz_git=$(CDPATH= cd -P "$raiz_git" && pwd -P) ||
  falhar 'Não foi possível localizar a raiz informada pelo Git.'
test "$raiz_git" = "$raiz" || falhar 'O script deve estar na pasta scripts do clone.'
test -r scripts/validar-base.sh || falhar 'O validador scripts/validar-base.sh está indisponível.'

configurar_hook() {
  test "$modo_hook" != ignorar || return 0

  if destino=$(git config --get core.hooksPath); then
    if test "$destino" = .githooks; then
      printf '%s\n' 'Hook de commits já configurado.'
    else
      printf '%s\n' 'Configuração de hooks do desenvolvedor preservada.'
    fi
    return 0
  else
    test "$?" -eq 1 || falhar 'Não foi possível consultar core.hooksPath.'
  fi

  hooks_git=$(git rev-parse --git-path hooks)
  for hook in "$hooks_git"/*
  do
    case "$hook" in *.sample) continue ;; esac
    if test -f "$hook" && test -x "$hook"; then
      printf '%s\n' 'Hooks existentes do Git foram preservados.'
      return 0
    fi
  done

  if test "$modo_hook" = perguntar; then
    if ! test -t 0; then
      printf '%s\n' 'Para ativar o hook sem interação, execute com --ativar-hook.'
      return 0
    fi
    printf '%s' 'Ativar o hook de commits neste clone? [s/N] '
    IFS= read -r resposta || return 0
    case "$resposta" in [sS] | [sS][iI][mM]) ;; *) return 0 ;; esac
  fi

  test -x .githooks/commit-msg || falhar 'O hook .githooks/commit-msg precisa ser executável.'
  if git config --get commit.template >/dev/null; then
    printf '%s\n' 'Template de commit do desenvolvedor preservado.'
  else
    test "$?" -eq 1 || falhar 'Não foi possível consultar commit.template.'
    test -r .gitmessage || falhar 'O template de commit .gitmessage está indisponível.'
    git config --local commit.template .gitmessage
  fi
  git config --local core.hooksPath .githooks
  printf '%s\n' 'Hook de commits ativado neste clone.'
}

preparar_ambiente() (
  if ! test -f .env.example || test -L .env.example; then
    return 0
  fi
  if test -e .env || test -L .env; then
    printf '%s\n' '.env existente preservado.'
    return 0
  fi

  git check-ignore --quiet -- .env || falhar 'O Git precisa ignorar .env antes de sua criação.'
  for comando in mktemp cat link rm
  do
    command -v "$comando" >/dev/null 2>&1 || falhar "Pré-requisito para preparar .env ausente: $comando."
  done

  umask 077
  temporario=$(mktemp .env.bootstrap.XXXXXXXX)
  trap 'rm -f "$temporario"' 0
  trap 'exit 1' HUP INT TERM
  cat .env.example > "$temporario"

  # O link publica a cópia pronta sem substituir um arquivo criado em paralelo.
  if link "$temporario" .env 2>/dev/null; then
    printf '%s\n' '.env preparado a partir de .env.example.'
  elif test -e .env || test -L .env; then
    printf '%s\n' '.env existente preservado.'
  else
    falhar 'Não foi possível criar .env a partir de .env.example.'
  fi
)

preparar_ambiente
configurar_hook
sh scripts/validar-base.sh

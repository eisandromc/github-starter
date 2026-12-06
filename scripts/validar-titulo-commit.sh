#!/bin/sh
set -eu

falhar() {
  printf '%s\n' 'Use tipo(escopo): descrição. Exemplo: fix(auth): renovar token expirado.' >&2
  exit 1
}

titulo=${1-}
padrao='(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9][a-z0-9._-]*\))?!?: [^[:space:][:cntrl:]][^[:cntrl:]]*'

case "$titulo" in
  *'
'*) falhar ;;
esac

printf '%s\n' "$titulo" | LC_ALL=C grep -Eqx "$padrao" || falhar

@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "ERRORLEVEL="
set "NoDefaultCurrentDirectoryInExePath=1"
set "BASH_GIT="
for /f "delims=" %%I in ('git.exe --exec-path 2^>nul') do set "BASH_GIT=%%I/../../../bin/bash.exe"
set "BASH_GIT=%BASH_GIT:/=\%"
if not exist "%BASH_GIT%" (
  >&2 echo Git Bash indisponivel. Instale o Git for Windows e confira se git.exe esta no PATH.
  exit /b 1
)

set "ARQUIVO_CONVERSOR=%~f0"
pushd "%~dp0.." >nul || exit /b 1
"%BASH_GIT%" --noprofile --norc -o pipefail -c "tr -d '\r' | sed -n '/^# INICIO_GERADOR$/,$p' | bash --noprofile --norc" < "%ARQUIVO_CONVERSOR%"
set "RESULTADO=%ERRORLEVEL%"
popd
exit /b %RESULTADO%

# INICIO_GERADOR
set -euo pipefail

if ! prefixo_git=$(git rev-parse --show-prefix 2>/dev/null) ||
  [[ -n $prefixo_git || $(git rev-parse --is-inside-work-tree) != true ]]; then
  printf '%s\n' 'O conversor precisa estar na pasta scripts de um clone Git.' >&2
  exit 1
fi

lista=$(mktemp)
modelo=''
trap 'rm -f -- "$lista" "$modelo"' EXIT
modelo=$(mktemp)
git ls-files -z --cached --others --exclude-standard -- '*.sh' > "$lista"

escrever_lancador() {
  cat <<'BAT'
@echo off
rem Lancador gerado por converter.bat.
setlocal EnableExtensions DisableDelayedExpansion
set "ERRORLEVEL="
set "NoDefaultCurrentDirectoryInExePath=1"
set "BASH_GIT="
for /f "delims=" %%I in ('git.exe --exec-path 2^>nul') do set "BASH_GIT=%%I/../../../bin/bash.exe"
set "BASH_GIT=%BASH_GIT:/=\%"
if not exist "%BASH_GIT%" (
  >&2 echo Git Bash indisponivel. Instale o Git for Windows e confira se git.exe esta no PATH.
  exit /b 1
)

set "ARQUIVO_SH=%~dpn0.sh"
if not exist "%ARQUIVO_SH%" (
  >&2 echo O arquivo .sh correspondente ao lancador nao foi encontrado.
  exit /b 1
)
set "ARQUIVO_SH=%ARQUIVO_SH:\=/%"
BAT
  printf 'pushd "%%~dp0%s" >nul || exit /b 1\n' "$1"
  cat <<'BAT'
"%BASH_GIT%" --noprofile --norc -- "%ARQUIVO_SH%" %*
set "RESULTADO=%ERRORLEVEL%"
popd
exit /b %RESULTADO%
BAT
}

status=0
while IFS= read -r -d '' origem; do
  [[ -f $origem && ! -L $origem ]] || continue
  destino=${origem%.sh}.bat

  raiz=.
  restante=$origem
  while [[ $restante == */* ]]; do
    raiz="..\\$raiz"
    restante=${restante#*/}
  done
  escrever_lancador "$raiz" | awk '{ printf "%s\r\n", $0 }' > "$modelo"

  if [[ -f $destino && ! -L $destino ]] && cmp -s -- "$modelo" "$destino"; then
    printf 'Ja gerado: %s\n' "$destino"
  elif [[ -e $destino || -L $destino ]]; then
    printf 'Destino existente preservado: %s\n' "$destino" >&2
    status=1
  elif (set -C; cat -- "$modelo" > "$destino"); then
    printf 'Gerado: %s\n' "$destino"
  else
    status=1
  fi
done < "$lista"
exit "$status"

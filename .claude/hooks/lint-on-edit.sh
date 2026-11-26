#!/usr/bin/env bash
# Hook PostToolUse: roda o linter no arquivo que o Claude acabou de editar.
# Exit 0 = ok/silencioso; exit 2 = erros de lint enviados de volta ao Claude (stderr) para ele corrigir.
set -uo pipefail

input=$(cat)
file=$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')
if [ -z "$file" ] || [ ! -f "$file" ]; then exit 0; fi

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

run() {
  # Roda o comando só se a ferramenta existir; captura a saída.
  command -v "$1" >/dev/null 2>&1 || return 0
  out=$("$@" 2>&1) || { echo "Lint falhou em $file:" >&2; echo "$out" >&2; exit 2; }
}

case "$file" in
  *.js|*.jsx|*.ts|*.tsx|*.mjs|*.cjs)
    [ -x node_modules/.bin/eslint ] && run node_modules/.bin/eslint --fix "$file" ;;
  *.py)
    run ruff check --fix "$file"
    run ruff format "$file" ;;
  *.go)
    run gofmt -l -w "$file" ;;
  *.sh)
    run shellcheck "$file" ;;
esac

exit 0

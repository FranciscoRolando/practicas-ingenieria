#!/usr/bin/env bash
# Instala los ganchos de git del repositorio en .git/hooks.
# Uso: ./git-hooks/instalar.sh
set -euo pipefail

HOOKS_DIR="$(cd "$(dirname "$0")" && pwd)"
GIT_HOOKS="$(git rev-parse --git-dir)/hooks"
mkdir -p "$GIT_HOOKS"

for hook in "$HOOKS_DIR"/*; do
    nombre="$(basename "$hook")"
    case "$nombre" in
        instalar.sh|*.md) continue ;;
    esac
    cp "$hook" "$GIT_HOOKS/$nombre"
    chmod +x "$GIT_HOOKS/$nombre"
    echo "Instalado gancho: $nombre"
done

echo "Ganchos listos. Pruébalos con: git commit"
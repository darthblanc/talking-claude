#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sed "s|__PROJECT_ROOT__|${PROJECT_ROOT}|g" \
    "${PROJECT_ROOT}/.claude/settings.json.template" \
    > "${PROJECT_ROOT}/.claude/settings.json"

echo "Setup complete. Claude hooks configured for: $PROJECT_ROOT"

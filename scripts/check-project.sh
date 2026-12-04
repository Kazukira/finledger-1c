#!/usr/bin/env bash

set -u

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

failed=0

pass() {
    printf 'OK   %s\n' "$1"
}

fail() {
    printf 'FAIL %s\n' "$1"
    failed=1
}

for required_file in README.md .gitignore .env.example docker-compose.yml; do
    if [[ -f "$required_file" ]]; then
        pass "$required_file exists"
    else
        fail "$required_file is missing"
    fi
done

if git ls-files --error-unmatch .env >/dev/null 2>&1; then
    fail ".env is tracked by Git"
else
    pass ".env is not tracked by Git"
fi

if docker compose config --quiet >/dev/null 2>&1; then
    pass "Docker Compose configuration is valid"
else
    fail "Docker Compose configuration is invalid"
fi

language_server="${BSL_LANGUAGE_SERVER:-$HOME/.local/share/finledger/tools/bsl-language-server.jar}"
if [[ -f "$language_server" ]]; then
    if java -jar "$language_server" analyze \
        --srcDir ./src/Configuration \
        --workspaceDir . \
        --reporter console >/dev/null; then
        pass "BSL static analysis"
    else
        fail "BSL static analysis"
    fi
else
    printf 'SKIP BSL Language Server not found: %s\n' "$language_server"
fi

if (( failed != 0 )); then
    exit 1
fi

printf 'Project checks completed. 1C platform checks are not included.\n'

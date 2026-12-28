#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

if ! command -v hugo >/dev/null; then
    echo "请先安装 Hugo Extended，版本见 .github/workflows/deploy.yml。" >&2
    exit 1
fi

if [ ! -f themes/stack/theme.toml ]; then
    echo "请先运行 git submodule update --init --recursive。" >&2
    exit 1
fi

hugo version
hugo --minify "$@"

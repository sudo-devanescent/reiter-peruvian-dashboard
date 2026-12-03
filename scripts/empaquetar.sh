#!/usr/bin/env bash
# scripts/empaquetar.sh — Crea peruvian-plataforma.tar.gz (código sin secretos, sin .venv ni datos) para subirlo al VPS.
set -euo pipefail
cd "$(dirname "$0")/.."
tar --exclude-from=<(sed -e '/^#/d' -e '/^!/d' -e '/^$/d' -e 's#^\*\*/##' -e 's#/$##' .dockerignore) \
    --exclude='./deploy/modelos/*.onnx' -czf peruvian-plataforma.tar.gz .
echo "Creado peruvian-plataforma.tar.gz ($(du -h peruvian-plataforma.tar.gz | cut -f1))"

#!/usr/bin/env bash
set -euo pipefail

# Builds the React frontend and copies the output into Django static so that
# collectstatic can pick it up.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# ROOT_DIR == backend/
FRONTEND_DIR="$ROOT_DIR/frontend"
BACKEND_STATIC_DIR="$ROOT_DIR/static"

echo "[frontend] Building React app..."
cd "$FRONTEND_DIR"

# Ensure dependencies are installed in Railway build. If not, this will fail
# loudly so the deployment is fixed.
npm ci
npm run build

# Copy build output into backend/static so Django can collect it.
rm -rf "$BACKEND_STATIC_DIR"
mkdir -p "$BACKEND_STATIC_DIR"
cp -r dist/* "$BACKEND_STATIC_DIR/"

echo "[frontend] Build output copied to $BACKEND_STATIC_DIR"


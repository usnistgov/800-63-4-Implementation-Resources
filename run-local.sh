#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$ROOT_DIR/.venv"
MODE="${1:-run}"
PORT="${PORT:-8000}"

ensure_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: missing required command: $1" >&2
    exit 1
  fi
}

ensure_runtime_python() {
  ensure_cmd python3
}

ensure_venv() {
  ensure_runtime_python

  if [ ! -d "$VENV_DIR" ]; then
    python3 -m venv "$VENV_DIR"
  fi

  # shellcheck disable=SC1091
  source "$VENV_DIR/bin/activate"

  if ! command -v sphinx-build >/dev/null 2>&1; then
    python -m pip --isolated install --upgrade pip
    python -m pip --isolated install -r "$ROOT_DIR/requirements.txt"
  fi
}

build_site() {
  ensure_cmd make
  make -C "$ROOT_DIR" html
}

serve_site() {
  ensure_runtime_python

  if [ ! -d "$ROOT_DIR/public" ]; then
    echo "error: build output not found. Run './run-local.sh build' first." >&2
    exit 1
  fi

  echo "Serving http://127.0.0.1:${PORT}/"
  python3 -m http.server "$PORT" --directory "$ROOT_DIR/public"
}

live_site() {
  echo "Starting live-reload server at http://127.0.0.1:${PORT}/"
  python -m sphinx_autobuild "$ROOT_DIR/source" "$ROOT_DIR/public" --port "$PORT"
}

case "$MODE" in
  build)
    ensure_venv
    build_site
    ;;
  serve)
    serve_site
    ;;
  live)
    ensure_venv
    live_site
    ;;
  run)
    ensure_venv
    build_site
    serve_site
    ;;
  *)
    echo "usage: ./run-local.sh [build|serve|live]" >&2
    exit 2
    ;;
esac

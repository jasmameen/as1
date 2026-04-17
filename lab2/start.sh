#!/usr/bin/env sh
set -e
cd "$(dirname "$0")"
exec gunicorn run:app --bind "0.0.0.0:${PORT:-8080}"

#!/usr/bin/env sh
# Linux/macOS: python3 -m venv .venv && .venv/bin/pip install -r backend/requirements.txt ; then ./start.sh
cd "$(dirname "$0")/backend"
export FF_DATA_DIR="${FF_DATA_DIR:-$(cd .. && pwd)/data}"
exec ../.venv/bin/python -m uvicorn app.main:app --host 127.0.0.1 --port 8800

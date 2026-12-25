#!/usr/bin/env bash
# macOS Double-Click Launcher for RoboSkills Dashboard V0.2
set -euo pipefail
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "${APP_DIR}"
if [ ! -x "${APP_DIR}/.venv/bin/python" ]; then
  python3 -m venv "${APP_DIR}/.venv"
  "${APP_DIR}/.venv/bin/pip" install -r "${APP_DIR}/requirements.txt"
fi
(sleep 2 && open "http://127.0.0.1:8765") &
ROBOSKILLS_APP_ROOT="${APP_DIR}" "${APP_DIR}/.venv/bin/python" -m application.main --host 127.0.0.1 --port 8765

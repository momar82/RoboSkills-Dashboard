#!/usr/bin/env bash
# RoboSkills Dashboard — Standalone 1-Click Launcher (Ubuntu 22.04 / Linux)
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT="${ROBOSKILLS_PORT:-8765}"
HOST="${ROBOSKILLS_HOST:-127.0.0.1}"
URL="http://${HOST}:${PORT}"

echo "============================================================"
echo "  RoboSkills Dashboard V0.2 (Standalone Robotics Console)"
echo "  App Root: ${APP_DIR}"
echo "  URL:      ${URL}"
echo "============================================================"

# 1. Prepare isolated Python virtual environment if needed
if [ ! -x "${APP_DIR}/.venv/bin/python" ]; then
  echo "[1/3] Creating local Python virtual environment (.venv)..."
  python3 -m venv "${APP_DIR}/.venv"
  "${APP_DIR}/.venv/bin/pip" install --upgrade pip >/dev/null 2>&1 || true
  "${APP_DIR}/.venv/bin/pip" install -r "${APP_DIR}/requirements.txt"
fi

# 2. Source ROS 2 Humble automatically if installed on student laptop
if [ -f "/opt/ros/humble/setup.bash" ]; then
  set +u
  source /opt/ros/humble/setup.bash
  set -u
  export RMW_IMPLEMENTATION="${RMW_IMPLEMENTATION:-rmw_cyclonedds_cpp}"
fi

# 3. Start backend & open standalone app window
echo "[2/3] Starting RoboSkills Dashboard backend on ${URL}..."
cd "${APP_DIR}"
ROBOSKILLS_APP_ROOT="${APP_DIR}" "${APP_DIR}/.venv/bin/python" -m application.main --host "${HOST}" --port "${PORT}" &
SERVER_PID=$!
trap 'kill "${SERVER_PID}" 2>/dev/null || true' EXIT INT TERM

for _ in $(seq 1 25); do
  if curl -fsS "${URL}/api/v1/health" >/dev/null 2>&1; then
    break
  fi
  sleep 0.3
done

echo "[3/3] Opening RoboSkills Dashboard..."
if command -v google-chrome >/dev/null 2>&1; then
  google-chrome --app="${URL}" >/dev/null 2>&1 &
elif command -v chromium-browser >/dev/null 2>&1; then
  chromium-browser --app="${URL}" >/dev/null 2>&1 &
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${URL}" >/dev/null 2>&1 &
fi

echo "Dashboard is running at ${URL} — press Ctrl+C to stop."
wait "${SERVER_PID}"

#!/usr/bin/env bash
# Install a clickable Ubuntu Desktop & Applications Menu icon for RoboSkills Dashboard
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
chmod +x "${APP_DIR}/launch_dashboard.sh"

DESKTOP_ENTRY="[Desktop Entry]
Version=1.0
Type=Application
Name=RoboSkills Dashboard
Comment=Standalone WorldSkills Studica AMR Setup, Kit 70211 Config & Control Dashboard
Exec=bash -lc '\"${APP_DIR}/launch_dashboard.sh\"'
Icon=${APP_DIR}/dashboard/frontend/assets/roboskills_icon.svg
Terminal=true
Categories=Education;Science;Robotics;
"

mkdir -p "${HOME}/.local/share/applications"
echo "${DESKTOP_ENTRY}" > "${HOME}/.local/share/applications/roboskills-dashboard.desktop"
chmod +x "${HOME}/.local/share/applications/roboskills-dashboard.desktop"

if [ -d "${HOME}/Desktop" ]; then
  echo "${DESKTOP_ENTRY}" > "${HOME}/Desktop/RoboSkills-Dashboard.desktop"
  chmod +x "${HOME}/Desktop/RoboSkills-Dashboard.desktop"
fi

echo "[SUCCESS] Installed 'RoboSkills Dashboard' launcher in Applications & Desktop!"

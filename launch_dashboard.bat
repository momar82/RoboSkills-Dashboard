@echo off
REM Windows Double-Click Launcher for RoboSkills Dashboard V0.2
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Creating Python virtual environment...
  python -m venv .venv
  .venv\Scripts\pip.exe install -r requirements.txt
)
start "" http://127.0.0.1:8765
set ROBOSKILLS_APP_ROOT=%cd%
.venv\Scripts\python.exe -m application.main --host 127.0.0.1 --port 8765

@echo off
setlocal
rem AI Fashion Factory V1 - first-time setup on Windows.
rem Needs Python 3.12 or newer. Several Python versions can be installed side by side:
rem the "py" launcher picks the right one, so an older Python 3.11 on PATH does not matter.
cd /d "%~dp0"

set "PY="
for %%V in (3.14 3.13 3.12) do (
  if not defined PY (
    py -%%V -c "import sys" >nul 2>&1 && set "PY=py -%%V"
  )
)
if not defined PY (
  python -c "import sys; sys.exit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>&1 && set "PY=python"
)
if not defined PY (
  echo.
  echo  Python 3.12 or newer was not found.
  echo  Install it from https://www.python.org/downloads/windows/
  echo  ^(tick "Add python.exe to PATH" and keep the "py launcher" option^), then run this file again.
  echo  Installed versions:
  py -0 2>nul
  python --version 2>nul
  pause
  exit /b 1
)
echo Using %PY%
%PY% --version

if exist .venv\Scripts\python.exe (
  .venv\Scripts\python -c "import sys; sys.exit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>&1 || (
    echo The existing .venv uses an older Python: recreating it.
    rmdir /s /q .venv
  )
)
if not exist .venv\Scripts\python.exe (
  %PY% -m venv .venv || goto :err
)
.venv\Scripts\python -m pip install --upgrade pip
.venv\Scripts\python -m pip install -r backend\requirements.txt || goto :err
echo.
echo Setup done. Run start_windows.bat
pause
exit /b 0
:err
echo.
echo Setup failed. Copy the messages above and send them to us.
pause
exit /b 1

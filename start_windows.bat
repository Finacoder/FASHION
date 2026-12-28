@echo off
rem Starts the server on http://127.0.0.1:8800 . Data (database, files, secret key) goes to the "data" folder.
cd /d "%~dp0backend"
if "%FF_DATA_DIR%"=="" set FF_DATA_DIR=%~dp0data
start "" http://127.0.0.1:8800
..\.venv\Scripts\python -m uvicorn app.main:app --host 127.0.0.1 --port 8800
pause

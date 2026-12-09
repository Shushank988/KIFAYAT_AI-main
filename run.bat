@echo off
setlocal
cd /d "%~dp0"

if not exist ".env" (
    copy ".env.example" ".env" >nul
)

if not exist "venv\Scripts\python.exe" (
    echo Creating local virtual environment...
    py -3 -m venv venv
)

if exist "venv\Scripts\python.exe" (
    set "PYTHON=venv\Scripts\python.exe"
) else (
    where python >nul 2>nul
    if not errorlevel 1 (
        set "PYTHON=python"
    ) else (
        echo Python is not installed or not available on PATH.
        echo Install Python 3.11, 3.12, or 3.14, then run this file again.
        pause
        exit /b 1
    )
)

"%PYTHON%" -m pip install -r requirements.txt
if errorlevel 1 (
    echo Dependency installation failed.
    pause
    exit /b 1
)

echo =====================================================================
echo Starting Kifayat Context Gateway ^& Helpdesk (http://127.0.0.1:8000)
echo =====================================================================

"%PYTHON%" -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000 --reload

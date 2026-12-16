@echo off
cd /d "%~dp0"
echo Starting TK Code Studio...
node scripts/live.mjs start
if %ERRORLEVEL% NEQ 0 (
    echo Failed to start TK Code Studio. Ensure Node.js 18+ is installed.
    pause
)

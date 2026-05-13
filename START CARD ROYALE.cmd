@echo off
setlocal
cd /d "%~dp0"

set "PORT=4173"
set "URL=http://127.0.0.1:%PORT%"

if exist ".\node.exe" (
  start "Card Royale Server" /min ".\node.exe" "server.js"
) else (
  start "Card Royale Server" /min node "server.js"
)

timeout /t 1 /nobreak >nul
start "" "%URL%"

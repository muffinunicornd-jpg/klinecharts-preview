@echo off
chcp 65001 >nul
cd /d "%~dp0"

rem If the dev server is already running, just open the browser.
powershell -NoProfile -Command "try { $c = New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1', 5173); $c.Close(); Start-Process 'http://127.0.0.1:5173/'; exit 0 } catch { exit 1 }"
if not errorlevel 1 exit /b 0

if not exist node_modules (
  echo Installing dependencies for the first time...
  call npm.cmd install
)

start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 3; Start-Process 'http://127.0.0.1:5173/'"
call npm.cmd run dev -- --host 127.0.0.1 --port 5173 --strictPort
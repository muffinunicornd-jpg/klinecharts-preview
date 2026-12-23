@echo off
chcp 65001 >nul
cd /d "%~dp0"

if not exist node_modules (
  echo 首次运行，正在安装依赖...
  call npm.cmd install
)

start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 3; Start-Process 'http://127.0.0.1:5173/'"
call npm.cmd run dev -- --host 127.0.0.1 --port 5173 --strictPort

@echo off
title Arquivo Retro — Super Nintendo & PlayStation 1
cd /d "%~dp0"
echo Verificando se ja existe um servidor antigo na porta 3000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000 " ^| findstr "LISTENING"') do (
  echo Encerrando instancia anterior do servidor ^(PID %%a^)...
  taskkill /F /PID %%a >nul 2>&1
)
echo Iniciando Arquivo Retro ^(SNES ^& PlayStation 1^) em http://localhost:3000 ...
start "" cmd /c "timeout /t 1 /nobreak >nul && start http://localhost:3000"
node app\server.mjs
pause

@echo off
REM Servidor local con recarga automatica: guarda el archivo en tu editor y el navegador se actualiza solo.
cd /d "%~dp0"
where npx >nul 2>nul
if errorlevel 1 (
  echo Necesitas instalar Node.js: https://nodejs.org  ^(version LTS^)
  pause
  exit /b
)
npx --yes live-server --port=8000 --open=/configurador-biblioteca.html

@echo off
rem Doble clic para instalar la pestana nueva de Celulink.
rem Si el .ps1 no esta junto a este archivo, lo descarga primero.
set "PS1=%~dp0Instalar-Celulink.ps1"
if not exist "%PS1%" (
  set "PS1=%TEMP%\Instalar-Celulink.ps1"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -UseBasicParsing -Uri 'https://cdn.jsdelivr.net/gh/piztian/celulink@main/descargas/Instalar-Celulink.ps1' -OutFile '%TEMP%\Instalar-Celulink.ps1'"
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
echo.
pause

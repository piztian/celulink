# Instalador de la pestana nueva de Celulink (Windows).
# Descomprime la extension en Documents\Celulink, abre chrome://extensions/ y deja la ruta en el portapapeles.
# Uso: doble clic en Instalar-Celulink.bat (o: powershell -ExecutionPolicy Bypass -File Instalar-Celulink.ps1)
param(
    [string]$Destino = (Join-Path $env:USERPROFILE 'Documents\Celulink'),
    [switch]$SinAbrir
)

$ErrorActionPreference = 'Stop'
$zipUrl   = 'https://cdn.jsdelivr.net/gh/piztian/celulink@main/descargas/celulink-nueva-pestana.zip'
$zipLocal = Join-Path $PSScriptRoot 'celulink-nueva-pestana.zip'
$zipTmp   = Join-Path $env:TEMP 'celulink-nueva-pestana.zip'

Write-Host ''
Write-Host '== Instalador de Celulink - Inicio ==' -ForegroundColor Cyan

# 1) Obtener el paquete: usa el .zip que esta al lado, o lo descarga
if (Test-Path $zipLocal) {
    $origen = $zipLocal
    Write-Host 'Usando el paquete incluido en esta carpeta.'
} else {
    Write-Host 'Descargando el paquete...'
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipTmp -UseBasicParsing
    $origen = $zipTmp
}

# 2) Instalar en la carpeta fija (si ya existia, se reemplaza)
if (Test-Path $Destino) { Remove-Item $Destino -Recurse -Force }
New-Item -ItemType Directory -Path $Destino | Out-Null
Expand-Archive -Path $origen -DestinationPath $Destino -Force
Write-Host "Archivos instalados en: $Destino" -ForegroundColor Green

# 3) Dejar la ruta lista para pegar en el dialogo de Chrome
Set-Clipboard -Value $Destino

if (-not $SinAbrir) {
    # Abrir chrome://extensions/ en Chrome o Edge (lo que este instalado)
    $navegadores = @(
        (Join-Path ${env:ProgramFiles} 'Google\Chrome\Application\chrome.exe'),
        (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe'),
        (Join-Path ${env:ProgramFiles(x86)} 'Microsoft\Edge\Application\msedge.exe')
    )
    $navegador = $navegadores | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($navegador) { Start-Process $navegador 'chrome://extensions/' }
    else { Write-Host 'No encontre Chrome ni Edge. Abre chrome://extensions/ a mano.' -ForegroundColor Yellow }
    Start-Process explorer.exe $Destino
}

Write-Host ''
Write-Host 'Ultimo paso (en el navegador que se abrio):' -ForegroundColor Cyan
Write-Host '  1. Activa "Modo de desarrollador" (esquina superior derecha).'
Write-Host '  2. Pulsa "Cargar descomprimida".'
Write-Host '  3. Pega la ruta (ya esta en el portapapeles) y pulsa "Seleccionar carpeta".'
Write-Host '  4. Abre una pestana nueva.'
Write-Host ''

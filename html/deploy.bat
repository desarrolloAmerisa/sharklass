@echo off
REM Script de despliegue para Windows
REM VPS: 74.208.167.195

set VPS_IP=74.208.167.195
set VPS_USER=root
set VPS_PASS=VCRjg96z
set PROJECT_DIR=/root/sharklas

echo 🚀 Iniciando despliegue de Sharklas en VPS...

REM Verificar si pscp está disponible (PuTTY)
where pscp >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Error: Se requiere PuTTY (pscp y plink)
    echo 📥 Descarga PuTTY desde: https://www.putty.org/
    pause
    exit /b 1
)

echo 📦 Instalando dependencias en el VPS...
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "apt update && apt upgrade -y"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "apt install -y docker.io docker-compose"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "systemctl start docker && systemctl enable docker"

echo 📁 Creando directorio del proyecto...
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "mkdir -p %PROJECT_DIR%"

echo 📤 Subiendo archivos al VPS...
pscp -r -pw %VPS_PASS% * %VPS_USER%@%VPS_IP%:%PROJECT_DIR%/

echo 🔧 Configurando permisos...
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "cd %PROJECT_DIR% && chmod +x start.sh"

echo 🔥 Configurando firewall...
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "ufw allow 22/tcp"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "ufw allow 80/tcp"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "ufw allow 443/tcp"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "ufw --force enable"

echo 🐳 Iniciando contenedores Docker...
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "cd %PROJECT_DIR% && docker-compose down"
plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "cd %PROJECT_DIR% && docker-compose up -d --build"

echo ✅ ¡Despliegue completado!
echo.
echo 🌐 Tu sitio debería estar disponible en:
echo    http://%VPS_IP%
echo.
echo 📋 Para configurar tu dominio:
echo    1. Ve a tu proveedor de DNS
echo    2. Crea un registro A: @ → %VPS_IP%
echo    3. Crea un registro A: www → %VPS_IP%
echo    4. Espera la propagación DNS (5-30 minutos)
echo.
echo 🔍 Para revisar el estado:
echo    plink -ssh -pw %VPS_PASS% %VPS_USER%@%VPS_IP% "docker ps"

pause
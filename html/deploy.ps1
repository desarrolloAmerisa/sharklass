# Script PowerShell para desplegar Sharklas
# VPS: 74.208.167.195

$VPS_IP = "74.208.167.195"
$VPS_USER = "root"
$VPS_PASS = "VCRjg96z"
$PROJECT_DIR = "/root/sharklas"

Write-Host "🚀 Iniciando despliegue de Sharklas en VPS..." -ForegroundColor Green

# Función para ejecutar comandos SSH
function Run-SSHCommand {
    param($Command)
    $securePassword = ConvertTo-SecureString $VPS_PASS -AsPlainText -Force
    $credential = New-Object System.Management.Automation.PSCredential ($VPS_USER, $securePassword)
    
    # Usar plink si está disponible
    if (Get-Command plink -ErrorAction SilentlyContinue) {
        plink -ssh -pw $VPS_PASS "$VPS_USER@$VPS_IP" $Command
    } else {
        Write-Host "❌ Se requiere PuTTY (plink) para ejecutar comandos SSH" -ForegroundColor Red
        Write-Host "📥 Descarga PuTTY desde: https://www.putty.org/" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "📦 Instalando dependencias en el VPS..." -ForegroundColor Blue
Run-SSHCommand "apt update && apt upgrade -y"
Run-SSHCommand "apt install -y docker.io docker-compose"
Run-SSHCommand "systemctl start docker && systemctl enable docker"

Write-Host "📁 Creando directorio del proyecto..." -ForegroundColor Blue
Run-SSHCommand "mkdir -p $PROJECT_DIR"

Write-Host "📤 Subiendo archivos al VPS..." -ForegroundColor Blue
if (Get-Command pscp -ErrorAction SilentlyContinue) {
    pscp -r -pw $VPS_PASS * "$VPS_USER@$VPS_IP`:$PROJECT_DIR/"
} else {
    Write-Host "❌ Se requiere PuTTY (pscp) para subir archivos" -ForegroundColor Red
    Write-Host "📥 Descarga PuTTY desde: https://www.putty.org/" -ForegroundColor Yellow
    exit 1
}

Write-Host "🔧 Configurando permisos..." -ForegroundColor Blue
Run-SSHCommand "cd $PROJECT_DIR && chmod +x start.sh"

Write-Host "🔥 Configurando firewall..." -ForegroundColor Blue
Run-SSHCommand "ufw allow 22/tcp"
Run-SSHCommand "ufw allow 80/tcp"
Run-SSHCommand "ufw allow 443/tcp"
Run-SSHCommand "ufw --force enable"

Write-Host "🐳 Iniciando contenedores Docker..." -ForegroundColor Blue
Run-SSHCommand "cd $PROJECT_DIR && docker-compose down"
Run-SSHCommand "cd $PROJECT_DIR && docker-compose up -d --build"

Write-Host ""
Write-Host "✅ ¡Despliegue completado!" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Tu sitio debería estar disponible en:" -ForegroundColor Cyan
Write-Host "   http://$VPS_IP" -ForegroundColor White
Write-Host ""
Write-Host "📋 Para configurar tu dominio:" -ForegroundColor Yellow
Write-Host "   1. Ve a tu proveedor de DNS"
Write-Host "   2. Crea un registro A: @ → $VPS_IP"
Write-Host "   3. Crea un registro A: www → $VPS_IP"
Write-Host "   4. Espera la propagación DNS (5-30 minutos)"
Write-Host ""
Write-Host "🔍 Para revisar el estado:" -ForegroundColor Magenta
Write-Host "   plink -ssh -pw $VPS_PASS $VPS_USER@$VPS_IP `"docker ps`""

Read-Host "Presiona Enter para continuar..."
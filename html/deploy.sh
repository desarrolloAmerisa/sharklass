#!/bin/bash

# Script de despliegue automatizado para Sharklas
# VPS: 74.208.167.195
# Usuario: root

VPS_IP="74.208.167.195"
VPS_USER="root"
VPS_PASS="VCRjg96z"
PROJECT_DIR="/root/sharklas"

echo "🚀 Iniciando despliegue de Sharklas en VPS..."

# Función para ejecutar comandos en el VPS
run_remote() {
    sshpass -p "$VPS_PASS" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_IP" "$1"
}

# Función para copiar archivos al VPS
copy_to_vps() {
    sshpass -p "$VPS_PASS" scp -r -o StrictHostKeyChecking=no "$1" "$VPS_USER@$VPS_IP:$2"
}

echo "📦 Instalando dependencias en el VPS..."

# Actualizar sistema e instalar Docker
run_remote "apt update && apt upgrade -y"
run_remote "apt install -y docker.io docker-compose sshpass"
run_remote "systemctl start docker && systemctl enable docker"
run_remote "usermod -aG docker root"

echo "📁 Creando directorio del proyecto..."
run_remote "mkdir -p $PROJECT_DIR"

echo "📤 Subiendo archivos al VPS..."
copy_to_vps "./*" "$PROJECT_DIR/"

echo "🔧 Configurando permisos..."
run_remote "cd $PROJECT_DIR && chmod +x start.sh"

echo "🔥 Configurando firewall..."
run_remote "ufw allow 22/tcp"
run_remote "ufw allow 80/tcp" 
run_remote "ufw allow 443/tcp"
run_remote "ufw --force enable"

echo "🐳 Iniciando contenedores Docker..."
run_remote "cd $PROJECT_DIR && docker-compose down"
run_remote "cd $PROJECT_DIR && docker-compose up -d --build"

echo "✅ ¡Despliegue completado!"
echo ""
echo "🌐 Tu sitio debería estar disponible en:"
echo "   http://$VPS_IP"
echo ""
echo "📋 Para configurar tu dominio:"
echo "   1. Ve a tu proveedor de DNS"
echo "   2. Crea un registro A: @ → $VPS_IP"
echo "   3. Crea un registro A: www → $VPS_IP"
echo "   4. Espera la propagación DNS (5-30 minutos)"
echo ""
echo "🔍 Comandos útiles:"
echo "   Ver logs: ssh root@$VPS_IP 'cd $PROJECT_DIR && docker-compose logs -f'"
echo "   Reiniciar: ssh root@$VPS_IP 'cd $PROJECT_DIR && docker-compose restart'"
echo "   Estado: ssh root@$VPS_IP 'docker ps'"
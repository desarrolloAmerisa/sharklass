# 🚀 Guía Rápida de Despliegue - Sharklas VPS

## 📋 Información de tu VPS
- **IP:** 74.208.167.195
- **Usuario:** root
- **Contraseña:** VCRjg96z

## ⚡ Despliegue Rápido (Opción 1 - Recomendada)

### Windows con PuTTY:
1. Descarga PuTTY: https://www.putty.org/
2. Ejecuta: `deploy.bat`

### Windows con PowerShell:
1. Ejecuta: `deploy.ps1`

### Linux/Mac:
1. Instala sshpass: `sudo apt install sshpass` (Ubuntu) o `brew install sshpass` (Mac)
2. Ejecuta: `chmod +x deploy.sh && ./deploy.sh`

## 🔧 Despliegue Manual (Opción 2)

### 1. Conectar al VPS
```bash
ssh root@74.208.167.195
# Contraseña: VCRjg96z
```

### 2. Instalar Docker
```bash
apt update && apt upgrade -y
apt install -y docker.io docker-compose
systemctl start docker && systemctl enable docker
```

### 3. Subir archivos
Desde tu computadora local:
```bash
scp -r * root@74.208.167.195:/root/sharklas/
```

### 4. Configurar firewall
```bash
ufw allow 22/tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable
```

### 5. Ejecutar Docker
```bash
cd /root/sharklas
chmod +x start.sh
docker-compose up -d --build
```

## 🌐 Configurar tu Dominio

### Paso 1: Registros DNS
En tu proveedor de dominio, crea estos registros:
- **Tipo A:** `@` → `74.208.167.195`
- **Tipo A:** `www` → `74.208.167.195`

### Paso 2: Esperar propagación DNS (5-30 minutos)
Verificar con:
```bash
nslookup tudominio.com
```

### Paso 3: Activar SSL (después de configurar DNS)
```bash
# Editar docker-compose.ssl.yml con tu dominio
# Luego ejecutar:
docker-compose -f docker-compose.ssl.yml up -d
```

## 🔍 Verificar Estado

### Ver si el sitio funciona:
http://74.208.167.195

### Comandos útiles:
```bash
# Ver contenedores ejecutándose
ssh root@74.208.167.195 "docker ps"

# Ver logs
ssh root@74.208.167.195 "cd /root/sharklas && docker-compose logs -f"

# Reiniciar servicios
ssh root@74.208.167.195 "cd /root/sharklas && docker-compose restart"
```

## 🆘 Solución de Problemas

### Si el sitio no carga:
1. Verificar que Docker esté ejecutándose: `docker ps`
2. Ver logs: `docker-compose logs`
3. Verificar firewall: `ufw status`

### Si hay problemas con SSL:
1. Verificar que el dominio apunte a la IP correcta
2. Esperar propagación DNS completa
3. Revisar logs de certbot

### Reiniciar todo:
```bash
cd /root/sharklas
docker-compose down
docker-compose up -d --build
```

## 📞 URLs de Acceso
- **Desarrollo:** http://74.208.167.195
- **Con dominio:** http://tudominio.com (después de configurar DNS)
- **Con SSL:** https://tudominio.com (después de configurar SSL)

---
**¡Tu sitio Sharklas estará listo en pocos minutos! 🦈**
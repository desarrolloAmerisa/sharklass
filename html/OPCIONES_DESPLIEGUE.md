# 🚀 Despliega shark-las.com en tu VPS

## ⚡ OPCIÓN 1: PowerShell Nativo (SIN descargas)

### Paso 1: Configurar DNS PRIMERO
1. Ve a tu proveedor de dominio (donde compraste shark-las.com)
2. Configura estos registros:
   - **A Record:** `@` → `74.208.167.195`
   - **A Record:** `www` → `74.208.167.195`
3. Espera 15-30 minutos para propagación

### Paso 2: Conectar y desplegar
```powershell
# Ejecuta estos comandos uno por uno en PowerShell:

# 1. Conectar al VPS
ssh root@74.208.167.195

# 2. Una vez conectado, ejecuta:
apt update && apt upgrade -y
apt install -y docker.io docker-compose
systemctl start docker && systemctl enable docker

# 3. Crear directorio
mkdir -p /root/sharklas
cd /root/sharklas

# 4. Configurar firewall
ufw allow 22/tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable

# 5. Crear el archivo docker-compose.yml básico
cat > docker-compose.yml << 'EOF'
version: '3.8'
services:
  sharklas-web:
    image: nginx:alpine
    ports:
      - "80:80"
    restart: unless-stopped
    volumes:
      - ./html:/usr/share/nginx/html
    command: |
      sh -c "
      mkdir -p /usr/share/nginx/html &&
      echo '<h1>🦈 Sharklas está funcionando!</h1><p>IP: 74.208.167.195</p><p>Dominio: shark-las.com</p>' > /usr/share/nginx/html/index.html &&
      nginx -g 'daemon off;'
      "
EOF

# 6. Ejecutar Docker
docker-compose up -d

# 7. Verificar que funcione
docker ps
curl localhost
```

## ⚡ OPCIÓN 2: Descargar PuTTY y usar script automático

1. Descarga PuTTY: https://www.putty.org/
2. Ejecuta: `deploy.bat`

## 🔍 Verificar que funciona:

### Inmediatamente:
- http://74.208.167.195

### Después de configurar DNS (15-30 min):
- http://shark-las.com
- http://www.shark-las.com

## 📞 Estado del DNS:
```powershell
nslookup shark-las.com
```

---
**¿Cuál opción prefieres? ¿PowerShell manual o descargar PuTTY?**
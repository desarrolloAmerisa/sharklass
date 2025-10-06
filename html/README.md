# Sharklas Docker Setup

## Descripción
Este proyecto contiene un sitio web estático de Sharklas dockerizado con Nginx para fácil despliegue en VPS.

## Archivos incluidos
- `Dockerfile` - Para desarrollo local
- `Dockerfile.production` - Para producción con SSL
- `docker-compose.yml` - Para desarrollo local
- `docker-compose.production.yml` - Para producción
- `nginx.conf` - Configuración de Nginx para desarrollo
- `nginx-production.conf` - Configuración de Nginx para producción con SSL

## Desarrollo Local

### Prerrequisitos
- Docker
- Docker Compose

### Instrucciones
1. Clonar o descargar el proyecto
2. Navegar al directorio del proyecto
3. Ejecutar:
```bash
docker-compose up -d
```
4. El sitio estará disponible en http://localhost

## Producción en VPS

### Prerrequisitos
- VPS con Docker y Docker Compose instalados
- Dominio configurado apuntando a la IP del VPS
- Puertos 80 y 443 abiertos en el firewall

### Instrucciones de despliegue

1. **Preparar archivos en el VPS:**
```bash
# Subir archivos al VPS (usar SCP, SFTP, o Git)
scp -r * user@your-vps-ip:/home/user/sharklas/
```

2. **Configurar variables de entorno:**
Editar `docker-compose.production.yml` y cambiar:
- `DOMAIN=your-domain.com` por tu dominio real
- `EMAIL=your-email@example.com` por tu email real

3. **Actualizar configuración de Nginx:**
Editar `nginx-production.conf` y cambiar:
- `your-domain.com` por tu dominio real en todas las ocurrencias

4. **Desplegar:**
```bash
cd /home/user/sharklas/
docker-compose -f docker-compose.production.yml up -d
```

5. **Verificar certificados SSL:**
Los certificados se generarán automáticamente la primera vez que se ejecute el contenedor.

## Configuración de Dominio

### 1. Configurar DNS
En tu proveedor de dominio, crear registros A:
- `@` (raíz) apuntando a la IP de tu VPS
- `www` apuntando a la IP de tu VPS

### 2. Verificar propagación DNS
```bash
nslookup your-domain.com
nslookup www.your-domain.com
```

### 3. Configurar firewall (Ubuntu/Debian)
```bash
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

## Comandos útiles

### Ver logs
```bash
docker-compose logs -f
```

### Reiniciar servicios
```bash
docker-compose restart
```

### Actualizar el sitio
1. Detener contenedores:
```bash
docker-compose down
```

2. Actualizar archivos del sitio

3. Reconstruir y ejecutar:
```bash
docker-compose up -d --build
```

### Renovar certificados SSL manualmente
```bash
docker-compose exec sharklas-web certbot renew
docker-compose exec sharklas-web nginx -s reload
```

## Estructura del proyecto
```
.
├── Dockerfile                      # Imagen para desarrollo
├── Dockerfile.production          # Imagen para producción con SSL
├── docker-compose.yml            # Compose para desarrollo
├── docker-compose.production.yml # Compose para producción
├── nginx.conf                     # Config Nginx desarrollo
├── nginx-production.conf          # Config Nginx producción
├── start.sh                       # Script de inicio para producción
├── .dockerignore                  # Archivos a ignorar en build
├── sharklas.com/                  # Archivos del sitio web
│   ├── index.html
│   ├── cdn/
│   ├── products/
│   └── ...
└── logs/                          # Logs de Nginx (se crea automáticamente)
```

## Solución de problemas

### El sitio no carga
1. Verificar que los contenedores estén ejecutándose:
```bash
docker ps
```

2. Verificar logs:
```bash
docker-compose logs
```

### Problemas con SSL
1. Verificar que el dominio apunte correctamente al VPS
2. Verificar que los puertos 80 y 443 estén abiertos
3. Revisar logs de certbot:
```bash
docker-compose exec sharklas-web cat /var/log/letsencrypt/letsencrypt.log
```

### Problemas de permisos
```bash
sudo chown -R $USER:$USER .
chmod +x start.sh
```
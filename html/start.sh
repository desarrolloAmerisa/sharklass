#!/bin/sh

# Iniciar nginx en segundo plano
nginx

# Esperar a que nginx esté listo
sleep 10

# Generar certificados SSL si no existen
if [ ! -f /etc/letsencrypt/live/$DOMAIN/fullchain.pem ]; then
    echo "Generando certificados SSL para $DOMAIN..."
    certbot --nginx -d $DOMAIN -d www.$DOMAIN --non-interactive --agree-tos --email $EMAIL --redirect
fi

# Configurar renovación automática de certificados
echo "0 12 * * * /usr/bin/certbot renew --quiet" | crontab -

# Recargar configuración de nginx
nginx -s reload

# Mantener el contenedor funcionando
tail -f /var/log/nginx/access.log
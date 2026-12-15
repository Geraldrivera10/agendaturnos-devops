# Imagen oficial y liviana de Nginx para servir contenido estático
FROM nginx:alpine
# Copia el sitio estático al directorio público de Nginx
COPY src/ /usr/share/nginx/html/
EXPOSE 80
# Verificación automática: la ruta de verificación debe responder
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://localhost/verificacion.html || exit 1

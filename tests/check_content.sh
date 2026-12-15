#!/usr/bin/env bash
# Comprobaciones de contenido del sitio estático. Falla (exit 1) si algo falta.
set -u
fallo=0
verificar() { # $1=archivo $2=texto esperado $3=descripcion
  if grep -q -- "$2" "$1"; then echo "OK   $3"; else echo "FALLA $3 ($1 no contiene '$2')"; fallo=1; fi
}
for f in src/index.html src/verificacion.html src/styles.css Dockerfile compose.yaml; do
  [ -f "$f" ] && echo "OK   existe $f" || { echo "FALLA no existe $f"; fallo=1; }
done
verificar src/index.html "Especialidades" "índice muestra especialidades"
verificar src/index.html "Horarios disponibles" "índice muestra horarios simulados"
verificar src/index.html "form-hora" "índice contiene formulario de solicitud"
verificar src/index.html "Estado general del servicio" "índice muestra estado del servicio"
verificar src/verificacion.html "estado=ok" "verificacion.html declara estado=ok"
verificar compose.yaml "8080:80" "compose publica 8080:80"
exit $fallo

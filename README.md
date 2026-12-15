# AgendaTurnos

Portal web estático (Nginx + Docker) de información y solicitud de horas médicas. Proyecto formativo DevOps (IACC, Unidad 3). Todos los datos son simulados; el formulario no envía información.

## Requisitos
Git, Docker Desktop (con Docker Compose) y un navegador.

## Ejecución local
```bash
docker compose up -d --build
docker compose ps
# Portal:       http://localhost:8080
# Verificación: http://localhost:8080/verificacion.html
docker logs agendaturnos-web
docker stats --no-stream agendaturnos-web
docker compose down
```

## Pruebas de contenido
```bash
bash tests/check_content.sh
```

## Pipeline (GitHub Actions)
`.github/workflows/ci-cd.yml`: **build** → **test** → **deploy** (simulado, solo push a `main`).
- En un *pull request* se ejecutan solo `build` y `test`.
- En un *push* a `main` se ejecutan `build`, `test` y `deploy`.

## Seguridad
No se versionan credenciales, tokens ni datos personales.

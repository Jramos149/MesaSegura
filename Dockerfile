
# Imagen base con Python 3.12
FROM python:3.12-slim-trixie

ARG APP_VERSION=local

ENV APP_VERSION=${APP_VERSION} \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MESA_DB=/data/mesa.sqlite3

LABEL org.opencontainers.image.title="MesaSegura" \
      org.opencontainers.image.description="Aplicacion segura MesaSegura" \
      org.opencontainers.image.revision="${APP_VERSION}"

WORKDIR /srv

# Crear directorio de datos para usuario sin privilegios
RUN mkdir -p /data \
    && chown 10001:10001 /data

# Instalar dependencias con hashes verificados
COPY requirements.txt /srv/requirements.txt

RUN python -m pip install \
    --no-cache-dir \
    --only-binary=:all: \
    --require-hashes \
    -r /srv/requirements.txt

# Copiar codigo de la aplicacion
COPY --chown=10001:10001 app/ /srv/app/

# Ejecutar sin privilegios administrativos
USER 10001:10001

EXPOSE 8000

CMD ["python", "-m", "app"]

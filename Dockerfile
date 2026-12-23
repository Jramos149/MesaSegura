
FROM python:3.12-slim-trixie

ARG APP_VERSION=local

ENV APP_VERSION=${APP_VERSION} \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MESA_DB=/data/mesa.sqlite3 \
    PIP_NO_CACHE_DIR=1

LABEL org.opencontainers.image.title="MesaSegura" \
      org.opencontainers.image.description="Aplicación segura de mesa de ayuda" \
      org.opencontainers.image.revision="${APP_VERSION}"

WORKDIR /srv

# Crear el directorio de datos y asignarlo al usuario no privilegiado.
RUN mkdir -p /data \
    && chown 10001:10001 /data

# Instalar dependencias verificando los hashes.
COPY requirements.txt /srv/requirements.txt

RUN python -m pip install \
    --no-cache-dir \
    --only-binary=:all: \
    --require-hashes \
    -r /srv/requirements.txt

# Copiar únicamente el código necesario.
COPY --chown=10001:10001 app/ /srv/app/

# Ejecutar la aplicación sin privilegios de root.
USER 10001:10001

EXPOSE 8000

CMD ["python", "-m", "app"]

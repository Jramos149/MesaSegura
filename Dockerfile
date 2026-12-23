
# Etapa de construcción
FROM python:3.12-slim-trixie AS builder

WORKDIR /build

COPY requirements.txt .

RUN python -m pip install \
    --no-cache-dir \
    --only-binary=:all: \
    --require-hashes \
    --target=/build/packages \
    -r requirements.txt

# Imagen final mínima, sin shell ni gestor de paquetes
FROM gcr.io/distroless/python3-debian13:nonroot

ARG APP_VERSION=local

ENV APP_VERSION=${APP_VERSION} \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MESA_DB=/tmp/mesa.sqlite3 \
    PYTHONPATH=/srv/packages:/srv

LABEL org.opencontainers.image.title="MesaSegura" \
      org.opencontainers.image.revision="${APP_VERSION}"

WORKDIR /srv

COPY --from=builder --chown=nonroot:nonroot \
    /build/packages/ /srv/packages/

COPY --chown=nonroot:nonroot app/ /srv/app/

USER nonroot:nonroot

EXPOSE 8000

CMD ["-m", "app"]

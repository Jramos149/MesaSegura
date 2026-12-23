FROM python:3.12-slim-bookworm

ARG APP_VERSION=local

ENV APP_VERSION=${APP_VERSION} \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MESA_DB=/data/mesa.sqlite3

LABEL org.opencontainers.image.revision="${APP_VERSION}"

WORKDIR /srv

RUN mkdir /data && chown 10001:10001 /data

COPY requirements.txt .

RUN python -m pip install \
    --no-cache-dir \
    --only-binary=:all: \
    --require-hashes \
    -r requirements.txt

COPY app/ app/

USER 10001:10001

EXPOSE 8000

CMD ["python", "-m", "app"]

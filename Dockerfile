# --- SECTION 1 : python-app ---
FROM python:3.12-alpine

COPY ./requirements.txt .

RUN pip install -r ./requirements.txt

COPY ./src /src

CMD python /src/app.py

# --- SECTION 2 : scan & build ---
# Base Debian minimale.
# En production, épinglez aussi le digest pour que Renovate/Dependabot
# ouvre une PR à chaque nouvelle base corrigée :
#   FROM debian:13-slim@sha256:<digest>
FROM debian:13-slim

# apt-get upgrade : applique les correctifs publiés depuis la sortie de la base.
# Tout dans un seul RUN, et on vide le cache apt pour garder une image légère.
RUN apt-get update \
 && apt-get upgrade -y \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*

# Ne pas tourner en root
RUN useradd --system --uid 10001 app
USER 10001

CMD ["sleep", "infinity"]


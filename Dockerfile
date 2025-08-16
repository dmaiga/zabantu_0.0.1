FROM python:3.13.3-slim-bookworm


WORKDIR /app

# Installation des dépendances système
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \ 
    && rm -rf /var/lib/apt/lists/*

# Installation UV pip (optionnel mais recommandé)
RUN pip install --no-cache-dir uv && \
    uv pip install --no-cache-dir --upgrade pip

# Copie et installation des requirements
COPY src/requirements.txt .
RUN uv pip install --no-cache-dir -r requirements.txt

# Copie de l'application
COPY src/ .

# Configuration des permissions
RUN chmod +x entrypoint.sh

EXPOSE 8000
CMD ["./entrypoint.sh"]
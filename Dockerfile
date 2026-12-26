# Image de base légère Python 3.11
FROM python:3.11-slim

# Répertoire de travail
WORKDIR /app

# Copier les dépendances en premier (optimisation du cache)
COPY requirements.txt .

# Installer les dépendances et nettoyer le cache pip
RUN pip install --no-cache-dir -r requirements.txt && \
    rm -rf /root/.cache/pip

# Copier le code source
COPY . .

# Variables d'environnement
ENV APP_VERSION=1.0
ENV PORT=5000

# Port exposé
EXPOSE 5000

# Commande de démarrage
CMD ["python", "application.py"]

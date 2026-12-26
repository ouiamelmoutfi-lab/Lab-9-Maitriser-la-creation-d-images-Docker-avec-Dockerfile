# Lab 9 — Maîtriser la création d'images Docker avec Dockerfile

Application web Python Flask conteneurisée à partir des consignes originales : `application.py` (`/` et `/health`), `requirements.txt`, `Dockerfile` optimisé (cache des dépendances + nettoyage pip), et `.dockerignore`.

## Exécution

```bash
docker build -t ma-application:1.0 .
docker run -d -p 8080:5000 --name mon-conteneur ma-application:1.0
curl http://localhost:8080
curl http://localhost:8080/health
docker logs mon-conteneur
docker stop mon-conteneur && docker rm mon-conteneur
```

## Captures

**Figure 01 — Structure, validation syntaxique de `application.py` et `Dockerfile` optimisé.**

![Vérification Dockerfile et app](captures/01-verification-dockerfile-app.png)

> **Remarque :** Docker Desktop n'était pas démarré sur ce poste lors de la génération. Les étapes `docker build`, `docker run` et `docker images` doivent être lancées une fois Docker Desktop démarré.

## Captures GitHub réelles

**Page principale du dépôt GitHub.**

![Dépôt GitHub](captures/02-github-repo.png)

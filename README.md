# Lab 9 — Maîtriser la création d'images Docker avec Dockerfile

Réalisation complète et réelle du Lab 9 avec **Docker Desktop (`29.9.2`)**, suivant pas à pas les consignes originales de l'enseignant et la présentation structurée du modèle `TP9_Dockerfile`.

> **Note sur le port hôte :** Le port `8080` étant déjà occupé par un processus Java local sur le poste, les conteneurs ont été publiés sur le port `8088` (`-p 8088:5000`), comme recommandé dans la consigne.

## Préparation de l'application

**Figure 01 — Prérequis et dossier de travail.** Docker est opérationnel (`29.9.2`) et le dossier du Lab contient les fichiers de départ.

![Prérequis Docker](captures/01-prerequis.png)

**Figure 02 — Application Flask initiale (`application.py`).** Expose `/` (message + version) et `/health` (`OK`, HTTP 200) sur le port `5000`.

![Application Flask initiale](captures/02-application.png)

**Figure 03 — Dépendances Python (`requirements.txt`).** Version verrouillée sur `flask==2.3.0`.

![Dépendances Python](captures/03-requirements.png)

## Création de l'image

**Figure 04 — Premier `Dockerfile`.** Image de base `python:3.11-slim`, installation des dépendances avant la copie du code pour optimiser le cache.

![Premier Dockerfile](captures/04-dockerfile.png)

**Figure 05 — Construction de la première image (`ma-application:1.0`).** Build Docker complet avec toutes les couches.

![Premier build](captures/05-premier-build.png)

**Figure 06 — Liste des images locales.** Vérification de `ma-application:1.0` (`213MB` sur disque, `51.9MB` contenu).

![Liste des images](captures/06-image.png)

**Figure 07 — Ajout du tag `stable`.** `ma-application:stable` pointe vers la même image que `1.0`.

![Ajout tag stable](captures/07-tag.png)

**Figure 08 — Suppression du tag `stable`.** Le tag `stable` est supprimé tandis que `1.0` reste disponible.

![Suppression tag stable](captures/08-tag-supprime.png)

## Lancement et vérification

**Figure 09 — Lancement du conteneur (`mon-conteneur`).** Démarrage détaché avec mapping `-p 8088:5000`.

![Lancement conteneur v1](captures/09-conteneur-v1.png)

**Figure 10 — État du conteneur et vérification `curl`.** Le conteneur est `Up` et répond sur `/` et `/health`.

![Vérification conteneur v1](captures/10-verification.png)

**Figure 11 — Page d'accueil Flask v1.0 dans le navigateur.**

![Accueil v1](captures/11-accueil.png)

**Figure 12 — Route `/health` dans le navigateur.**

![Health v1](captures/12-health.png)

**Figure 13 — Logs du conteneur Flask (`docker logs mon-conteneur`).**

![Logs conteneur](captures/13-logs.png)

**Figure 14 — Arrêt du conteneur (`docker stop mon-conteneur`).**

![Arrêt conteneur](captures/14-arret.png)

**Figure 15 — Suppression du conteneur (`docker rm mon-conteneur`).**

![Suppression conteneur](captures/15-suppression.png)

## Modification et cache

**Figure 16 — Application modifiée (`application.py`).** Le message devient `Hello, Docker Optimisé! Version {version}`.

![Application modifiée](captures/16-app-modifiee.png)

**Figure 17 — Reconstruction avec le cache (`ma-application:1.1`).** Les couches `WORKDIR`, `COPY requirements.txt` et `RUN pip install` sont réutilisées (`CACHED`).

![Reconstruction avec cache](captures/17-cache.png)

**Figure 18 — Lancement du conteneur v2 (`mon-conteneur-v2`).**

![Conteneur v2](captures/18-conteneur-v2.png)

**Figure 19 — Nouvelle version dans le navigateur.**

![Accueil v2](captures/19-accueil-v2.png)

**Figure 20 — Reconstruction sans cache (`docker build --no-cache -t ma-application:1.2 .`).**

![Build sans cache](captures/20-sans-cache.png)

## Fichier `.dockerignore`

**Figure 21 — Contenu copié dans `/app` avant `.dockerignore` (`ma-application:1.2`).**

![Contexte avant dockerignore](captures/21-contexte-avant.png)

**Figure 22 — Création du fichier `.dockerignore`.** Exclut les caches Python, `.git`, la documentation et `captures/`.

![Fichier dockerignore](captures/22-dockerignore.png)

**Figure 23 — Reconstruction avec `.dockerignore` (`ma-application:1.3`).**

![Build avec dockerignore](captures/23-build-ignore.png)

**Figure 24 — Contenu copié dans `/app` après `.dockerignore` (`ma-application:1.3`).**

![Contexte après dockerignore](captures/24-contexte-apres.png)

**Figure 25 — Comparaison de la taille dans `/app`.** Le volume copié passe de `1106287` octets à `408` octets (réduction de `1105879` octets, soit ~99,96 %).

![Comparaison contexte](captures/25-comparaison-contexte.png)

## Optimisation de l'image

**Figure 26 — `Dockerfile` optimisé.** Utilise `python:3.11-slim` et nettoie `/root/.cache/pip`.

![Dockerfile optimisé](captures/26-dockerfile-optimise.png)

**Figure 27 — Construction de l'image optimisée (`ma-application:1.4`).**

![Build optimisé](captures/27-build-optimise.png)

**Figure 28 — Comparaison des 5 images (`docker images ma-application`).**

![Images finales](captures/28-images-finales.png)

**Figure 29 — Historique des couches (`docker history ma-application:1.4`).**

![Historique des couches](captures/29-couches.png)

**Figure 30 — Conteneur final (`mon-conteneur-final` sur `ma-application:1.4`).**

![Conteneur final](captures/30-conteneur-final.png)

**Figure 31 — Page d'accueil finale dans le navigateur.**

![Accueil final](captures/31-accueil-final.png)

**Figure 32 — Route `/health` finale dans le navigateur.**

![Health final](captures/32-health-final.png)

## Capture GitHub réelle

**Figure 33 — Page principale du dépôt GitHub.**

![Dépôt GitHub Lab 9](captures/33-github-repo.png)

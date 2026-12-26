# McAsid Blocky Stories Studio

Interface web expérimentale pour piloter le moteur original McAsid Blocky Stories depuis un navigateur, y compris Android en mode ordinateur.

## Déploiement

Le dépôt doit contenir `Dockerfile`, `render.yaml` et `source-bundle.zip`. Le Dockerfile extrait le bundle, installe Chromium/Playwright et FFmpeg, puis lance l'application.

Sur Render : **New → Blueprint → choisir ce dépôt**. Le Blueprint configure un service Starter, un disque persistant de 1 Go et un mot de passe généré automatiquement. Le service n'est pas gratuit. Vérifier le coût affiché par Render avant de confirmer.

Au premier accès, utiliser `admin` comme nom d'utilisateur et récupérer `STUDIO_PASSWORD` dans les variables d'environnement du service Render.

## Limites de cette première version

- Interface de création de projet, édition du script et import de narration.
- Synchronisation basée sur les pauses via FFmpeg ; Faster-Whisper n'est pas installé.
- Prévisualisation et rendu final sont des commandes du moteur original exécutées côté serveur.
- Le rendu WebGL/Chromium doit être validé sur l'instance Render réelle.
- Cette application est une première version : vérifier les journaux de tâche avant de considérer un MP4 comme livré.

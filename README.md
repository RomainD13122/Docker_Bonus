# TP Bonus - Conteneurisation PHPhilm

J’ai mis en conteneur mon projet de fin de module en PHP (Architecture MVC / PDO) fait en Février, avec un truc genre gestion de cinéma: consultation de films, séances, réservations, et aussi une petite zone admin, enfin voilà.

## Liens
- **Dépôt GitHub :** https://github.com/RomainD13122/PHP
- **Dépôt GitHub :** https://github.com/RomainD13122/Docker_Bonus.git
- **Registry Docker Hub :** https://hub.docker.com/r/romain13122/php-film
## Architecture & Ports
Le projet est séparé en deux conteneurs , pas plus compliqué que ça :
- **cinema_web_container** (Apache / PHP 8.2) → disponible en local sur `8080`
- **cinema_db_container** (MySQL 8.0) → exposé en `3306` pour les vérifs rapides

## Lancement
Pour lancer tout le bazar (le schéma SQL `init.sql` se glisse tout seul pendant le premier démarrage) :

```bash
docker compose up -d
```

Le conteneur web attend que MySQL soit vraiment opérationnel, avec un healthcheck, comme il faut parfois.

## URL d’accès
Quand c’est OK: http://localhost:8080

## Identifiants de test

| Rôle | Login | Mot de passe |
|---|---|---|
| Admin | admin | admin123 |

## Variables d’environnement
Bonne nouvelle, toutes les variables sont déjà définies avec des valeurs par défaut, donc pas besoin de configurer à la main.

| Variable | Valeur par défaut |
|---|---|
| `DB_ROOT_PASSWORD` | `root_cinema_pass` |
| `DB_NAME` | `phphilm_db` |
| `DB_USER` | `cinema_user` |
| `DB_PASSWORD` | `cinema_pass` |

## CI/CD
Y a un pipeline GitHub Actions dans `.github/workflows/docker.yml` qui reconstruit, puis pousse automatiquement l’image sur Docker Hub à chaque push sur `main`, voilà.
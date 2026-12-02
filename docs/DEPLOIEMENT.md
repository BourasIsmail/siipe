# Déploiement

## Architecture

```
Navigateur ──HTTPS──> https://grh.entraide.ma (Cloudflare)
                          │
                          ├─ /       ──> gateway réseau ──> VM :80 (nginx) ──> frontend Next.js :3000
                          └─ /api/*  ──> gateway réseau ──> VM :8080 directement, préfixe /api retiré
                                              │
                                              └─ nginx (bloc 8080, voir nginx-8080-bridge.conf.example)
                                                     remet /api ──> backend Spring Boot (port interne,
                                                     SERVER_PORT, ex. 8081)
                                                              │
                                                              └──> MySQL externe (hôte séparé)
```

Confirmé par capture réseau (`tcpdump` sur le port 8080 pendant une requête réelle vers
`https://grh.entraide.ma/api/auth/login`) : le gateway de l'organisation parle **directement**
au port 8080 de la VM pour tout ce qui passe par `/api/`, en retirant le préfixe `/api` au
passage — il ne passe pas par le nginx du port 80. Le backend Spring Boot ne mappe que des
routes sous `/api/...`, donc une requête qui arrive sans ce préfixe tombe sur le comportement
par défaut de Spring Security (401, corps JSON par défaut `{timestamp, status, error, path}`).

## Sur la VM

- `docker-compose.yml` à la racine du dépôt : deux services, `backend` (Spring Boot) et
  `frontend` (Next.js), tous deux en `network_mode: host` — ils se bindent directement sur les
  ports de la VM (8080 et 3000 par défaut), ce qui évite tout changement du nginx existant pour
  l'accès direct par port 80/3000/8080.
- MySQL n'est **pas** dans Docker — base externe, atteinte via `DB_URL` dans `.env`.
- `.env` à la racine (jamais commité, voir `.env.example`) : identifiants DB réels, secret JWT,
  origines CORS, chemin des uploads existants, URL publique de l'API, et `SERVER_PORT` si le
  pont du port 8080 (ci-dessous) est nécessaire.
- nginx sur le port 80 : config existante, inchangée — proxy `/` vers le frontend (3000) et
  `/api/` vers le backend (8080, ou `SERVER_PORT` si déplacé).
- **Pont pour le gateway réseau** (nécessaire uniquement si un gateway/passerelle externe parle
  directement au port 8080 en retirant `/api`, comme confirmé ci-dessus) : le vrai backend est
  déplacé sur un port interne (`SERVER_PORT`, ex. 8081), et un second bloc nginx prend
  possession du port 8080 pour remettre le préfixe `/api` avant de transmettre. Voir
  `docs/nginx-8080-bridge.conf.example` — à adapter avec la vraie IP du gateway (trouvée via
  `tcpdump`) et à installer dans `/etc/nginx/sites-available/` sur la VM (ce fichier nginx n'est
  pas géré par Docker Compose, il reste une config système de la VM comme le reste de nginx).

## Mise à jour

```bash
cd /home/administrateur/siipe
git pull origin main
sudo docker compose up -d --build
```

Flyway applique automatiquement les migrations de schéma au démarrage du backend — aucune étape
manuelle requise, y compris la toute première fois sur la base de production existante (voir le
mécanisme `baseline-on-migrate` dans `application.yml`).

## Points de vigilance

- Le port 3000 (frontend) et le port 8080 (backend, ou le pont ci-dessus) sont actuellement
  accessibles directement depuis le réseau, pas seulement via nginx sur le port 80. À restreindre
  si besoin (pare-feu, ou `allow`/`deny` dans nginx) une fois le bon périmètre d'IP confirmé.
- Le niveau de sécurité Cloudflare (challenge anti-bot) peut bloquer certains clients
  (confirmé avec `curl`) avant même d'atteindre le gateway — à ajuster côté dashboard Cloudflare
  si ça affecte de vrais utilisateurs, indépendamment du pont ci-dessus.

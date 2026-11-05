# LANlab

Homelab simulé sur Proxmox VE, isolé du LAN physique. Le schéma complet est dans [LANlab_architecture.html](LANlab_architecture.html).

## Architecture (résumé)

- **VNet SDN « LANlab » (zones1)** : `10.10.1.0/24`, passerelle `10.10.1.254` (SNAT vers « Internet » simulé), DHCP dynamique `10.10.1.225–253`
- **VM Debian · Docker** : `10.10.1.1` — héberge tous les services (Nginx Proxy Manager, wg-easy, Authentik, Nextcloud, SiYuan, Portainer, PostgreSQL, Redis, AdGuard Home)
- **VM TrueNAS Scale** : `10.10.1.2` — stockage NFS (port `2049`, export limité à `10.10.1.1`) + pool de sauvegardes
- **VM Windows 10** : `10.10.1.3` — client de test, simule le LAN

## Étape 1 — VM Debian : installer Docker

Sur la VM Debian (`10.10.1.1`), depuis un clone de ce dépôt :

```bash
sudo ./scripts/install-docker.sh
```

Le script :

1. Installe Docker CE + le plugin Compose (dépôt officiel Docker pour Debian)
2. Active et démarre le service `docker`
3. Ajoute l'utilisateur courant au groupe `docker`
4. Crée les deux réseaux du schéma : `proxy` (reverse proxy / services exposés) et `DBSQL` (PostgreSQL, Redis, internes)

Vérification :

```bash
docker --version
docker compose version
docker network ls
```

## Prochaines étapes

- Monter les exports NFS de TrueNAS (`/mnt/nas` pour les données Nextcloud, `/mnt/nas/backups` pour les dumps SQL et SiYuan)
- Déployer les stacks Docker service par service (NPM, wg-easy, Authentik, Nextcloud, SiYuan, Portainer, PostgreSQL, Redis, AdGuard Home)

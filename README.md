# ☁️ LANlab

> Homelab complet sous forme de simulation LANlab, déployé sur **Proxmox** dans un réseau isolé.

---

## 📋 Vue d'ensemble

LANlab est un environnement de laboratoire virtuel reproduisant un réseau d'entreprise simplifié. L'infrastructure repose sur Proxmox avec un pare-feu **nftables** configuré en **SNAT** pour permettre aux VMs d'accéder à Internet tout en restant isolées du LAN principal.

| Élément | Détail |
|---------|--------|
| **Hyperviseur** | Proxmox VE (configuré via [Server-proxmox](https://github.com/TheskellMalo/Server-proxmox)) |
| **Réseau** | VNet LANlab isolé — subnet `10.10.1.0/24` |
| **Pare-feu** | nftables (SNAT / règles forward) |
| **VMs** | Debian (Docker) · Windows 10 (simulation PC host) · TrueNAS (simulation NAS) |

---

## 🐳 Services Docker prévus

| Service | Description | Fichier source |
|---------|-------------|----------------|
| **AdGuard Home** | DNS + DHCP | `apps/a update/adguardhome.yml` |
| **Nginx Proxy Manager** | Reverse proxy + SSL | `apps/npm/compose.yml` |
| **PostgreSQL** | Base de données | `apps/postgresql/compose.yml` |
| **Nextcloud** | Cloud personnel | `apps/a update/nextcloud.yml` |
| **Redis** | Cache Nextcloud | `apps/a update/redis.yml` |
| **PocketID** | SSO / authentification | `apps/a update/pocketid.yml` |
| **WireGuard (wg-easy)** | VPN accès distant | `apps/a update/wg-easy.yml` |
| **Seq** | Logging centralisé | `apps/seq/seq-npm.yml` |

### Réseaux Docker

- `proxy` — réseau reverse proxy (externe, partagé entre stacks)
- `db` — réseau base de données (interne)

```bash
docker network create db
docker network create proxy
```

---

## 📁 Contenu du repo

| Fichier | Description |
|---------|-------------|
| `LAN-lab-notion.md` | Documentation complète du projet (export de la page Notion « LAN-lab » — WIP) |
| `conversation-LANlab.md` | Export de la session de travail Vibe ayant produit ce projet |
| `LANlab_architecture.html` | Schéma interactif des applications et leurs interactions |
| `LANlab_apps_liste.html` | Liste détaillée des applications déployées *(local)* |
| `LANlab_architecture_technique.html` | Schéma technique avec IP et ports *(local)* |

---

## 🔗 Liens utiles

- **Configuration Proxmox / pare-feu :** [TheskellMalo/Server-proxmox](https://github.com/TheskellMalo/Server-proxmox)
- **Installation Docker (Debian) :** [docs.docker.com/engine/install/debian](https://docs.docker.com/engine/install/debian/)
- **Page Notion source :** « LAN-lab » (espace WIP)

---

> ⚠️ **Note :** Pour des raisons pratiques en laboratoire, le root est autorisé en SSH et les mots de passe sont simplifiés. **À ne pas reproduire en production.**

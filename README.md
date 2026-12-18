# â˜ï¸ LANlab

> Homelab complet sous forme de simulation LANlab, dÃ©ployÃ© sur **Proxmox** dans un rÃ©seau isolÃ©.

---

## ðŸ“‹ Vue d'ensemble

LANlab est un environnement de laboratoire virtuel reproduisant un rÃ©seau d'entreprise simplifiÃ©. L'infrastructure repose sur Proxmox avec un pare-feu **nftables** configurÃ© en **SNAT** pour permettre aux VMs d'accÃ©der Ã  Internet tout en restant isolÃ©es du LAN principal.

| Ã‰lÃ©ment | DÃ©tail |
|---------|--------|
| **Hyperviseur** | Proxmox VE (configurÃ© via [Server-proxmox](https://github.com/TheskellMalo/Server-proxmox)) |
| **RÃ©seau** | VNet LANlab isolÃ© â€” subnet `10.10.1.0/24` |
| **Pare-feu** | nftables (SNAT / rÃ¨gles forward) |
| **VMs** | Debian (Docker) Â· Windows 10 (simulation PC host) Â· TrueNAS (simulation NAS) |

---

## ðŸ³ Services Docker prÃ©vus

| Service | Description | Fichier source |
|---------|-------------|----------------|
| **AdGuard Home** | DNS + DHCP | `apps/a update/adguardhome.yml` |
| **Nginx Proxy Manager** | Reverse proxy + SSL | `apps/npm/compose.yml` |
| **PostgreSQL** | Base de donnÃ©es | `apps/postgresql/compose.yml` |
| **Nextcloud** | Cloud personnel | `apps/a update/nextcloud.yml` |
| **Redis** | Cache Nextcloud | `apps/a update/redis.yml` |
| **PocketID** | SSO / authentification | `apps/a update/pocketid.yml` |
| **WireGuard (wg-easy)** | VPN accÃ¨s distant | `apps/a update/wg-easy.yml` |
| **Seq** | Logging centralisÃ© | `apps/seq/seq-npm.yml` |

### RÃ©seaux Docker

- `proxy` â€” rÃ©seau reverse proxy (externe, partagÃ© entre stacks)
- `db` â€” rÃ©seau base de donnÃ©es (interne)

```bash
docker network create db
docker network create proxy
```

---

## ðŸ“ Contenu du repo

| Fichier | Description |
|---------|-------------|
| `LAN-lab-notion.md` | Documentation complÃ¨te du projet (export de la page Notion Â« LAN-lab Â» â€” WIP) |
| `conversation-LANlab.md` | Export de la session de travail Vibe ayant produit ce projet |
| `LANlab_architecture.html` | SchÃ©ma interactif des applications et leurs interactions |
| `LANlab_apps_liste.html` | Liste dÃ©taillÃ©e des applications dÃ©ployÃ©es *(local)* |
| `LANlab_architecture_technique.html` | SchÃ©ma technique avec IP et ports *(local)* |

---

## ðŸ”— Liens utiles

- **Configuration Proxmox / pare-feu :** [TheskellMalo/Server-proxmox](https://github.com/TheskellMalo/Server-proxmox)
- **Installation Docker (Debian) :** [docs.docker.com/engine/install/debian](https://docs.docker.com/engine/install/debian/)
- **Page Notion source :** Â« LAN-lab Â» (espace WIP)

---

> âš ï¸ **Note :** Pour des raisons pratiques en laboratoire, le root est autorisÃ© en SSH et les mots de passe sont simplifiÃ©s. **Ã€ ne pas reproduire en production.**


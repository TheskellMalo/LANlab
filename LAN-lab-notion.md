# ☁️ LAN-lab

> **Source :** Page Notion « LAN-lab » — chemin : `WIP`
> **URL :** https://app.notion.com/p/411abd9daa70807fa366c835a5c677f9
> **Dernière édition :** 2026-12-01T15:40:35.142Z

Dans ce projet, nous allons mettre en place un homelab complet, sous forme de simulation de type LANlab, déployé sur Proxmox dans un réseau isolé de mon LAN.

---

# Proxmox

Proxmox est configuré selon mon projet disponible sur GitHub.

🔗 **Bookmark :** https://github.com/TheskellMalo/Server-proxmox

Le réseau Proxmox est divisé en deux zones distinctes, isolées l'une de l'autre et du réseau local.

*[Image : schéma des zones réseau]*

La zone utilisée est liée au VNet LANlab (Glab pour Gaminglab).

*[Image : configuration VNet]*

Le **DHCP**, le **Subnet** et la **Gateway** se trouvent sur le réseau `10.10.1.0/24`

*[Images : configuration DHCP/Subnet/Gateway]*

Le réseau LANlab compte actuellement trois VM :

- Debian avec Docker
- Windows 10 (simulation de mon PC host)
- TrueNAS (simulation d'un NAS avec backup)

Le pare-feu a été configuré selon l'objectif initial : permettre à **LANlab** de communiquer avec **Internet**, sans aucune interaction avec les différents types de LAN.

*[Image : règles pare-feu]*

Pour rappel Proxmox a été configuré avec **nftables**, ce qui permet de mettre en place le **SNAT** (règles forward). Voir :

🔗 **Bookmark :** https://github.com/TheskellMalo/Server-proxmox

Règles pare-feu au niveau Datacenter

*[Images : règles pare-feu Datacenter]*

Une fois tout configuré, nous pouvons allumer les deux machines et nous y connecter en SSH depuis Windows. Nous pouvons ensuite passer à l'installation de Docker.

> ⚠️ **Pour des raisons pratiques, le root a été autorisé en SSH et les mots de passe ont été simplifiés pour faciliter les connexions et les diverses installations.**

*[Image : connexion SSH]*

---

# Docker

Il nous suffit de nous rendre sur la page web de Docker et de suivre les instructions d'installation pour Debian.

🔗 **Bookmark :** https://docs.docker.com/engine/install/debian/

## Déploiement

Dans ce cas, comme il s'agit d'une installation fresh, il n'est pas nécessaire d'exécuter la commande pour supprimer Docker et les résidus de fichiers présents.

### 1. Configurez le dépôt `apt` de Docker

> ⚠️ **Si vous n'êtes pas en root**

```bash
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
```

> ⚠️ **Si vous êtes en root**

```bash
# Add Docker's official GPG key:
apt update
apt install ca-certificates curl
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

apt update
```

### 2. Installez les packages Docker

> ⚠️ **Si vous n'êtes pas en root**

```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -Y
```

> ⚠️ **Si vous êtes en root**

```bash
apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -Y
```

Après l'installation, vérifiez que Docker est en cours d'exécution :

```bash
sudo systemctl status docker
# ou en root :
systemctl status docker
```

> 📝 **Si Docker ne tourne pas, démarrez-le manuellement**

```bash
sudo systemctl start docker
# ou en root :
systemctl start docker
```

*[Image : Docker fonctionnel via systemctl]*

### Présentation des applications & de l'architecture

Dans notre LAN virtuel, nous allons déployer cette liste de services. Chaque service répondra à un objectif ou une fonctionnalité.

📄 **Embed :** `LANlab_apps_liste.html`

Ci-dessous, le schéma complet présente les applications, leurs interactions et les communications extérieures prévues.

> 🖍️ **La bulle « Légende » est là pour faciliter la compréhension du schéma : elle peut être déplacée.**

📄 **Embed :** `LANlab_architecture.html`

---

# Configuration & déploiement

Le schéma ci-dessous est une version détaillée qui montrent les IP, ports.

📄 **Embed :** `LANlab_architecture_technique.html`

## Mise en place des réseaux

Petite mise au point sur ce qui est présent nativement après l'installation de Docker. On peut voir 3 réseaux : **bridge**, **host** et **none**.

```bash
docker network ls
```

*[Image : réseaux Docker natifs]*

Nous allons créer les réseaux nécessaires pour isoler les échanges entre conteneurs avec le driver bridge.

Les commandes pour créer les networks et vérifier qu'ils sont bien présents :

```bash
docker network create db
docker network create proxy
docker network ls
```

*[Image : réseaux créés]*

---

## Fichiers associés (présents dans le repo)

| Fichier | Description |
|---------|-------------|
| `LANlab_apps_liste.html` | Liste des applications déployées dans le LAN virtuel |
| `LANlab_architecture.html` | Schéma complet des applications et interactions |
| `LANlab_architecture_technique.html` | Schéma détaillé avec IP et ports |

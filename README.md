# Homelab — Infrastructure IT personnelle

Infrastructure complète montée et maintenue en autonomie sur hyperviseur bare-metal, dans le cadre de ma formation **Technicien Informatique de Proximité (RNCP 40799)** et de ma trajectoire vers les métiers systèmes & Cloud/DevOps.

Ce lab n'est pas un tutoriel suivi ligne par ligne : chaque brique a été construite, cassée, débuggée et documentée. L'objectif est de savoir **refaire sans tuto, expliquer simplement, et appliquer en situation réelle**.

---

## Architecture

```mermaid
graph TD
    MAC[MacBook Pro M5<br/>Poste d'administration] -->|HTTPS / RDP| PVE

    subgraph PVE[Proxmox VE — pve-tour.lab.local · 192.168.1.250]
        DC01[DC01<br/>Windows Server 2022<br/>AD DS + DNS<br/>192.168.1.241]
        CLIENT01[CLIENT01<br/>Windows 11<br/>Joint au domaine]
        GLPI[glpi-srv<br/>Debian 12 + LAMP<br/>GLPI · 192.168.1.200]
    end

    DC01 -->|Domaine lab.local| CLIENT01
    DC01 -->|DNS| GLPI
```

L'infrastructure de production tourne sur l'hyperviseur, administrée depuis le poste de confiance. Un poste Debian durci séparé (`acer-lab`) sert de bac à sable Linux d'apprentissage, volontairement isolé du reste — voir [durcissement Linux](docs/durcissement-linux.md).

---

## Composants

| Machine | Rôle | OS | Détails |
|---|---|---|---|
| `pve-tour` | Hyperviseur | Proxmox VE | i7-6700K, 16 Go RAM, SSD + HDD, bare-metal type 1 |
| `DC01` | Contrôleur de domaine | Windows Server 2022 | AD DS, DNS, GPO, serveur de fichiers |
| `CLIENT01` | Poste client | Windows 11 | Joint au domaine `lab.local` |
| `glpi-srv` | Gestion de parc & support | Debian 12 | Stack LAMP, GLPI |

Poste séparé, hors infrastructure : `acer-lab` (Debian 13 durci) — bac à sable Linux d'apprentissage, isolé du lab de production.

---

## Ce que ce lab démontre

**Systèmes Windows / Active Directory**
- Domaine AD monté de zéro (forêt, DNS, promotion du DC)
- OUs, comptes, groupes de sécurité, GPO appliquées et testées
- Serveur de fichiers avec permissions NTFS par groupe — accès refusé vérifié
- Provisionnement de comptes en masse par script PowerShell

**Support utilisateur (GLPI)**
- Installation et configuration de GLPI sur serveur Linux
- Cycle de ticket complet N1 : ouverture → prise en charge → suivi → clôture
- Gestion de parc : inventaire, équipements, liaison ticket/matériel
- Prise en main à distance (RDP)

**Linux & sécurité**
- Installation serveur Debian, gestion des services (`systemctl`, `journalctl`)
- Durcissement SSH : authentification par clé ed25519, désactivation du mot de passe
- Pare-feu `ufw`, surface d'attaque minimale

**Virtualisation & continuité**
- Gestion de VMs sous Proxmox (snapshots, cycle casse/restaure)
- Migration d'infrastructure entre hôtes par backup/restore (`vzdump` / `qmrestore`)

---

## Documentation détaillée

- [Active Directory](docs/active-directory.md) — domaine, OUs, GPO
- [Serveur de fichiers](docs/serveur-fichiers.md) — partage + permissions NTFS
- [GLPI & support](docs/glpi-support.md) — ticketing, parc, RDP
- [Durcissement Linux](docs/durcissement-linux.md) — SSH par clé, ufw

## Scripts

- [`Create-BulkADUsers.ps1`](scripts/Create-BulkADUsers.ps1) — création de comptes AD en masse

---

## Note de sécurité

Ce dépôt ne contient **aucun secret réel** : mots de passe, clés et tokens sont volontairement remplacés par des variables ou des invites de saisie. Les adresses IP sont des plages privées (RFC 1918) d'un réseau de laboratoire isolé.

---

*Lab en évolution continue. Prochaines étapes : versioning complet, conteneurisation (Docker), automatisation (Ansible), puis cloud (Azure / AWS + Terraform).*

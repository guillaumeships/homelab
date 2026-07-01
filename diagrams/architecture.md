# Architecture du lab

## Vue d'ensemble

```mermaid
graph TD
    subgraph BOX[Box / Passerelle · 192.168.1.254]
    end

    MAC[MacBook Pro M5<br/>Administration<br/>HTTPS · RDP]

    subgraph PVE[Proxmox VE · pve-tour · 192.168.1.250]
        direction TB
        DC01[DC01 · WS2022<br/>AD DS · DNS<br/>192.168.1.241]
        CLIENT01[CLIENT01 · Win11<br/>Membre du domaine]
        GLPI[glpi-srv · Debian 12<br/>LAMP · GLPI<br/>192.168.1.200]
    end

    BOX --- MAC
    BOX --- PVE
    MAC --> PVE
    DC01 -->|Domaine lab.local| CLIENT01
    DC01 -->|Résolution DNS| GLPI
```

`acer-lab` (Debian 13 durci) n'apparaît pas dans ce schéma : c'est un poste d'apprentissage local, volontairement isolé de l'infrastructure et sans administration à distance.

## Plan d'adressage

| Hôte | IP | Rôle |
|---|---|---|
| Passerelle | 192.168.1.254 | Box / routeur |
| pve-tour | 192.168.1.250 | Hyperviseur Proxmox |
| DC01 | 192.168.1.241 | Contrôleur de domaine + DNS |
| glpi-srv | 192.168.1.200 | Serveur GLPI |
| CLIENT01 | DHCP | Poste client Windows 11 |

Réseau de laboratoire isolé, plage privée RFC 1918.

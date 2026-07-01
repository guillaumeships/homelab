# GLPI — gestion de parc & support utilisateur

## Objectif
Déployer l'outil ITSM de référence en France et simuler le quotidien d'un technicien support N1 : ticketing, gestion de parc, prise en main à distance.

## Installation

- VM Debian 12 (`glpi-srv`, `192.168.1.200`), serveur pur sans interface graphique.
- Stack **LAMP** : Apache, MariaDB, PHP.
- GLPI installé, base de données dédiée, mots de passe par défaut changés immédiatement.

> Contrainte résolue en autonomie : incompatibilité PHP sur Debian 13 pour cette version de GLPI → bascule sur Debian 12, installation propre.

## Cycle de ticket complet (N1)

Simulation de bout en bout avec trois rôles :

1. **Utilisateur** (`mmartin`, profil Self-Service) — ouvre un ticket « Mon imprimante ne s'allume plus », catégorisé.
2. **Technicien** (`jdupont`) — prend en charge, s'attribue le ticket, change le statut, documente un suivi d'intervention, clôture avec solution.
3. **Admin** — consulte le tableau de bord et l'historique complet.

## Gestion de parc

- Lieux : `Siège > Bureau 12`.
- Équipements déclarés : ordinateur et imprimante (fabricant, modèle, n° de série, utilisateur, statut).
- Ticket lié à l'équipement concerné → historique des incidents par matériel (permet de détecter un équipement défaillant récurrent).

## Prise en main à distance

Connexion RDP depuis le poste d'administration vers `CLIENT01` — dépannage sans présence physique, le quotidien du support.

## Compétences démontrées
- Installation d'une application web sur serveur Linux (LAMP)
- Configuration des profils et catégories GLPI
- Maîtrise du cycle de vie d'un ticket
- Gestion d'inventaire de parc
- Prise en main à distance (RDP)

# Active Directory — domaine `lab.local`

## Objectif
Monter un domaine Active Directory complet de zéro et l'administrer comme en entreprise : identités centralisées, organisation logique, application de stratégies.

## Mise en place

1. **Contrôleur de domaine** — Windows Server 2022 (`DC01`, IP fixe `192.168.1.241`).
2. **Promotion en DC** — création d'une nouvelle forêt `lab.local`, installation du rôle DNS.
3. **DNS** — le client pointe son DNS vers le DC (`192.168.1.241`), condition indispensable au fonctionnement de l'AD.
4. **Jonction du client** — `CLIENT01` (Windows 11) joint au domaine.

## Organisation

- **OU** (unités d'organisation) : `lab > Utilisateurs` et `lab > Ordinateurs`.
- **Comptes** créés dans l'OU dédiée, connexion testée depuis le poste client.
- **Groupes de sécurité** avec convention de nommage (`GG_Comptabilité`) — les droits vont toujours à un groupe, jamais à un utilisateur individuel.

## GPO — stratégie de groupe

Bannière d'avertissement à l'ouverture de session, liée à l'OU `lab`, appliquée sur le poste client.

**Point clé débuggé en autonomie :** une GPO ne s'applique qu'aux objets présents dans l'OU liée. Un poste fraîchement joint atterrit par défaut dans le conteneur `Computers`, sur lequel on ne peut pas lier de GPO. Solution : déplacer l'objet ordinateur dans l'OU cible, puis `gpupdate /force`.

## Compétences démontrées
- Installation et promotion d'un contrôleur de domaine
- Gestion DNS intégrée à l'AD
- Structuration en OUs, comptes, groupes
- Création, liaison et dépannage de GPO

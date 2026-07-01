# Serveur de fichiers — partage sécurisé & permissions NTFS

## Objectif
Mettre à disposition un dossier partagé accessible uniquement à un groupe autorisé, et **prouver** qu'un utilisateur non autorisé est bloqué.

## Mise en place

Dossier `C:\Partages\Comptabilite` partagé sur `DC01`.

**Deux couches de permissions :**
- **Partage (réseau)** : ouvert (`Tout le monde` / Contrôle total).
- **NTFS (système de fichiers)** : contrôle fin — c'est là que se joue la sécurité réelle.

Quand les deux s'appliquent, **la plus restrictive gagne**. La bonne pratique : ouvrir le partage et tout contrôler en NTFS, pour n'avoir qu'une seule couche à gérer.

## Contrôle d'accès

- Héritage NTFS **désactivé** → base propre et maîtrisée.
- Permissions finales : `SYSTEM`, `Administrateurs`, `CRÉATEUR PROPRIÉTAIRE`, et le groupe `GG_Comptabilité` (Modification).
- `jdupont` (membre du groupe) → accès en lecture/écriture.
- `mmartin` (hors du groupe) → **accès refusé**.

## Concept clé : authentification vs autorisation

Deux blocages distincts observés en pratique :
- **Authentification** : un compte désactivé ne peut même pas ouvrir de session Windows.
- **Autorisation** : un compte actif mais hors du groupe entre dans Windows mais se voit refuser l'accès à la ressource.

## Compétences démontrées
- Distinction permissions de partage / NTFS
- Gestion des droits par groupe
- Maîtrise de l'héritage NTFS
- Vérification effective d'un accès refusé

# Durcissement Linux — poste `acer-lab` (Debian)

## Objectif
Configurer un poste Debian propre et le sécuriser dès l'installation, en appliquant le principe de surface d'attaque minimale.

> Ce poste est volontairement **isolé** de l'infrastructure du lab : bac à sable Linux d'apprentissage, sans compte de confiance, utilisé en local. Le service SSH a été désactivé une fois l'apprentissage terminé, la machine n'ayant pas d'usage d'administration à distance — appliquer le principe « un service ne tourne que s'il sert ».

## Configuration de base
- Installation Debian serveur/XFCE, utilisateur standard ajouté au groupe `sudo`.
- Dépôts officiels uniquement (`sources.list` vérifié), système à jour.
- IP fixe via `nmcli` — adresse stable, plus de DHCP.

## SSH par clé (durcissement principal)

Passage d'une authentification par mot de passe (brute-forçable) à une authentification par clé cryptographique.

1. Génération d'une paire **ed25519** (algorithme moderne) avec passphrase.
2. Dépôt de la clé publique dans `authorized_keys`.
3. Test de la connexion par clé **avant** toute désactivation — pour ne pas se verrouiller dehors.
4. Désactivation de l'authentification par mot de passe via un drop-in dédié :
   `/etc/ssh/sshd_config.d/99-hardening.conf` → `PasswordAuthentication no`.

**Vérification :** la commande `sshd -T` affiche la configuration **effective** réellement appliquée — seule source de vérité, indépendamment de ce que contiennent les fichiers.

Résultat : une tentative de connexion par mot de passe est rejetée (`Permission denied (publickey)`). Les attaques par force brute deviennent mécaniquement impossibles.

Le service SSH a ensuite été désactivé sur ce poste précis, faute d'usage d'administration à distance. La compétence (configuration et durcissement) reste transférable à tout serveur distant réel.

## Pare-feu
- `ufw` activé, **seul le port SSH autorisé**.
- Surface d'attaque réduite au strict nécessaire.

## Diagnostic système
Maîtrise de `systemctl` (état et pilotage des services) et `journalctl` (lecture des logs, suivi temps réel, filtrage par gravité) — les outils de première intervention quand un service tombe.

## Compétences démontrées
- Installation et configuration d'un poste Linux
- Authentification SSH par clé, désactivation du mot de passe
- Pare-feu et réduction de surface d'attaque
- Diagnostic via systemd

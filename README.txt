# Automatisation IAM : Onboarding & Offboarding

**Contexte :** *Il simule un processus d'entreprise automatisant l'arrivée (Onboarding) et le départ (Offboarding) de collaborateurs à partir d'un export RH standard.*

## Description du Projet
L'objectif de ce projet est d'automatiser la création et la suppression de comptes utilisateurs locaux sous Windows, ainsi que leur affectation à des groupes spécifiques (services), en lisant dynamiquement les données depuis un fichier plat (`.csv`). 

Ce projet démontre l'importance de l'automatisation pour éviter les erreurs humaines et gagner du temps lors du déploiement de postes ou de serveurs d'infrastructure.

## Technologies & Concepts Abordés
* **Langage :** Batch (Scripts Windows `CMD`).
* **Gestion des privilèges :** Vérification active des droits Administrateur (`net session`) avant l'exécution.
* **Parsing de données :** Découpage de chaînes de caractères complexes via la boucle `FOR /F` avec gestion des délimiteurs et des tokens.
* **Idempotence :** Le script peut être exécuté plusieurs fois sans générer d'erreurs critiques ni de doublons.
* **Clean-up (Tear-down) :** Approche sécuritaire avec un script dédié au nettoyage des environnements de test pour éviter les comptes orphelins.

## Fonctionnalités Principales
1. **`create_users.bat` (Le Déploiement) :**
   - Lit le fichier `employes.csv` (Prénom, Nom, Service).
   - Génère un identifiant normalisé (ex: `Prenom.Nom`).
   - Crée le compte utilisateur local avec un mot de passe standardisé.
   - Crée le groupe local (Service) s'il n'existe pas.
   - Assigne l'utilisateur à son groupe de rattachement.

2. **`delete_users.bat` (Le Nettoyage) :**
   - Relit la source de vérité (`employes.csv`).
   - Supprime silencieusement les comptes utilisateurs.
   - Nettoie les groupes locaux associés sans interrompre le script en cas d'absence.

## Installation et Utilisation
⚠️ **Avertissement :** Ces scripts modifient la base d'utilisateurs de la machine. Il est fortement recommandé de les exécuter dans une Machine Virtuelle (VM).

1. Éditer le fichier `employes.csv` pour y ajouter les collaborateurs cibles (Format : `Prenom;Nom;Service`).
2. Faire un clic droit sur `create_users.bat` -> **"Exécuter en tant qu'administrateur"**.
3. Vérifier la création via l'outil Windows (`lusrmgr.msc`).
4. Pour nettoyer l'environnement, lancer `delete_users.bat` en tant qu'administrateur.
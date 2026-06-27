# EXÉCUTION AUTOMATIQUE D'UN SCRIPT POWERSHELL AVEC LE PLANIFICATEUR DE TÂCHES WINDOWS

## Présentation

Ce script PowerShell automatise la création d'une tâche planifiée Windows permettant d'exécuter un script PowerShell de manière quotidienne.

Il vérifie l'existence du script à lancer, supprime une ancienne tâche portant le même nom si elle existe, crée une nouvelle tâche planifiée avec les privilèges les plus élevés, puis affiche un résumé de la configuration.

Le script est compatible avec Windows PowerShell 5.1 ainsi que PowerShell 7+.

---

# Objectifs

- Automatiser l'exécution d'un script PowerShell.
- Créer une tâche planifiée sans intervention manuelle.
- Exécuter le script chaque jour à une heure précise.
- Utiliser le compte SYSTEM.
- Exécuter avec les privilèges administrateur.
- Faciliter l'administration système.
- Automatiser les sauvegardes, audits et maintenances.

---

# Fonctionnalités

Le script permet notamment de :

- Vérifier que le fichier PowerShell existe.
- Supprimer automatiquement une ancienne tâche.
- Créer une nouvelle tâche planifiée.
- Définir l'heure d'exécution.
- Exécuter sous le compte SYSTEM.
- Exécuter avec les privilèges les plus élevés.
- Redémarrer automatiquement la tâche en cas d'échec.
- Autoriser l'exécution sur batterie.
- Démarrer la tâche dès que possible après une indisponibilité.
- Afficher un résumé de la configuration.
- Consulter la tâche créée.

---

# Variables principales

| Variable | Description |
|-----------|-------------|
| `$NomTache` | Nom de la tâche planifiée |
| `$Description` | Description de la tâche |
| `$CheminScript` | Chemin du script PowerShell à exécuter |
| `$HeureExecution` | Heure quotidienne d'exécution |

---

# Déroulement du script

## 1. Définition des paramètres

Le script commence par définir :

- le nom de la tâche
- la description
- le chemin du script
- l'heure d'exécution

---

## 2. Vérification du script

Avant toute création, PowerShell vérifie que le fichier :

```
C:\Scripts\Sauvegarde.ps1
```

existe.

Si le fichier est absent :

- un message d'erreur est affiché ;
- le script s'arrête immédiatement.

---

## 3. Recherche d'une ancienne tâche

Le script recherche une tâche portant le même nom.

Si elle existe :

- elle est supprimée automatiquement ;
- aucune confirmation n'est demandée.

Cela évite les doublons.

---

## 4. Création de l'action

L'action indique :

- quel programme exécuter (`powershell.exe`) ;
- quel script lancer ;
- avec quels paramètres.

Paramètres utilisés :

- `-ExecutionPolicy Bypass`
- `-NoProfile`
- `-File`

---

## 5. Création du déclencheur

Le déclencheur est configuré pour :

- une exécution quotidienne ;
- à 22h00.

Exemple :

```
Tous les jours
22:00
```

---

## 6. Compte utilisé

La tâche est exécutée avec :

```
SYSTEM
```

Avantages :

- aucun mot de passe à stocker ;
- accès complet au système ;
- exécution même lorsqu'aucun utilisateur n'est connecté.

---

## 7. Niveau de privilèges

Le script utilise :

```
RunLevel Highest
```

Cela permet :

- les opérations administrateur ;
- les sauvegardes système ;
- les modifications de services ;
- les opérations réseau avancées.

---

## 8. Paramètres supplémentaires

Les paramètres avancés permettent notamment :

- l'exécution sur batterie ;
- le redémarrage automatique après un échec ;
- le lancement dès que Windows est disponible ;
- une meilleure tolérance aux interruptions.

---

## 9. Enregistrement de la tâche

La tâche est enregistrée dans le Planificateur Windows grâce à :

```
Register-ScheduledTask
```

À partir de cet instant, elle devient active.

---

## 10. Affichage du résultat

Le script affiche un résumé contenant notamment :

- le nom de la tâche ;
- le chemin du script ;
- l'heure d'exécution ;
- le compte utilisé ;
- le niveau de privilège.

---

## 11. Consultation de la tâche

La commande :

```
Get-ScheduledTask
```

permet de vérifier que la tâche a bien été créée.

---

# Commandes utilisées

| Commande | Description |
|----------|-------------|
| `Test-Path` | Vérifie l'existence du script |
| `Get-ScheduledTask` | Recherche une tâche |
| `Unregister-ScheduledTask` | Supprime une tâche |
| `New-ScheduledTaskAction` | Définit l'action |
| `New-ScheduledTaskTrigger` | Crée le déclencheur |
| `New-ScheduledTaskPrincipal` | Définit le compte utilisé |
| `New-ScheduledTaskSettingsSet` | Configure les paramètres avancés |
| `Register-ScheduledTask` | Crée la tâche |
| `Start-ScheduledTask` | Lance immédiatement la tâche |
| `Stop-ScheduledTask` | Arrête la tâche |
| `Disable-ScheduledTask` | Désactive la tâche |
| `Enable-ScheduledTask` | Réactive la tâche |

---

# Exécution automatique

Après création, Windows exécutera automatiquement le script :

```
C:\Scripts\Sauvegarde.ps1
```

Tous les jours :

```
22h00
```

Sans intervention humaine.

---

# Cas d'utilisation

Ce script est particulièrement adapté pour automatiser :

- les sauvegardes de fichiers ;
- les sauvegardes de bases de données ;
- les copies réseau ;
- les nettoyages automatiques ;
- les rapports système ;
- les audits de sécurité ;
- les inventaires matériels ;
- les inventaires logiciels ;
- les mises à jour automatiques ;
- les scripts de cybersécurité ;
- les scripts d'administration Active Directory ;
- les tâches de supervision ;
- les scripts DevOps ;
- les tâches d'exploitation informatique.

---

# Avantages

- Entièrement automatisé.
- Facilement personnalisable.
- Réutilisable.
- Compatible avec les environnements professionnels.
- Aucune intervention utilisateur nécessaire.
- Fonctionne même sans session ouverte.
- Haute disponibilité grâce aux options de redémarrage.
- Administration simplifiée.

---

# Prérequis

- Windows 10, Windows 11 ou Windows Server.
- Windows PowerShell 5.1 ou PowerShell 7+.
- Droits administrateur.
- Service **Planificateur de tâches** actif.
- Script PowerShell existant à l'emplacement indiqué.

---

# Personnalisation

Vous pouvez facilement modifier :

- le nom de la tâche ;
- l'heure d'exécution ;
- le chemin du script ;
- le compte d'exécution ;
- la fréquence (quotidienne, hebdomadaire, mensuelle, au démarrage, à l'ouverture de session, etc.) ;
- les paramètres avancés ;
- les options de redémarrage.

---

# Bonnes pratiques

- Vérifier l'existence du script avant de créer la tâche.
- Utiliser des chemins absolus.
- Documenter les scripts avec des commentaires.
- Journaliser les exécutions dans un fichier de log.
- Tester le script manuellement avant son automatisation.
- Protéger les scripts contenant des informations sensibles.
- Contrôler régulièrement l'historique des tâches planifiées.
- Prévoir une gestion des erreurs (`Try/Catch`) dans le script appelé.
- Sauvegarder les scripts dans un répertoire dédié (par exemple `C:\Scripts`).
- Utiliser des noms de tâches explicites pour faciliter leur administration.

---

# Conclusion

Ce script constitue une solution robuste pour automatiser l'exécution quotidienne de scripts PowerShell via le Planificateur de tâches Windows. Il met en œuvre les bonnes pratiques d'administration en vérifiant les prérequis, en supprimant les doublons, en créant une tâche avec des privilèges élevés et des paramètres de fiabilité, ce qui en fait une base idéale pour les opérations de maintenance, de sauvegarde, d'audit et d'administration dans des environnements professionnels.

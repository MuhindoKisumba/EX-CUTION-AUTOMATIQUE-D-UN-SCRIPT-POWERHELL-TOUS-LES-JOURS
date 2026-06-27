###############################################################################
# EXÉCUTION AUTOMATIQUE D'UN SCRIPT POWERHELL TOUS LES JOURS
# VIA LE PLANIFICATEUR DE TÂCHES WINDOWS
#
# Description :
# - Exécute automatiquement le script C:\Scripts\Sauvegarde.ps1
# - Tous les jours à 22h00
# - Avec les privilèges les plus élevés
# - Compatible Windows PowerShell 5.1 et PowerShell 7+
###############################################################################

#------------------------------------------------------------------------------
# PARAMÈTRES
#------------------------------------------------------------------------------

$NomTache       = "Sauvegarde Quotidienne"
$Description    = "Exécute automatiquement une sauvegarde chaque jour à 22h00."
$CheminScript   = "C:\Scripts\Sauvegarde.ps1"
$HeureExecution = "22:00"

#------------------------------------------------------------------------------
# VÉRIFICATION DE L'EXISTENCE DU SCRIPT
#------------------------------------------------------------------------------

if (!(Test-Path $CheminScript))
{
    Write-Host "Le script est introuvable :" $CheminScript
    exit
}

#------------------------------------------------------------------------------
# SUPPRESSION DE L'ANCIENNE TÂCHE SI ELLE EXISTE
#------------------------------------------------------------------------------

if (Get-ScheduledTask -TaskName $NomTache -ErrorAction SilentlyContinue)
{
    Unregister-ScheduledTask `
        -TaskName $NomTache `
        -Confirm:$false

    Write-Host "Ancienne tâche supprimée."
}

#------------------------------------------------------------------------------
# CRÉATION DE L'ACTION
#------------------------------------------------------------------------------

$Action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-ExecutionPolicy Bypass -NoProfile -File `"$CheminScript`""

#------------------------------------------------------------------------------
# CRÉATION DU DÉCLENCHEUR (TOUS LES JOURS)
#------------------------------------------------------------------------------

$Trigger = New-ScheduledTaskTrigger `
    -Daily `
    -At $HeureExecution

#------------------------------------------------------------------------------
# EXÉCUTION AVEC LE COMPTE SYSTÈME
#------------------------------------------------------------------------------

$Principal = New-ScheduledTaskPrincipal `
    -UserId "SYSTEM" `
    -LogonType ServiceAccount `
    -RunLevel Highest

#------------------------------------------------------------------------------
# PARAMÈTRES DE LA TÂCHE
#------------------------------------------------------------------------------

$Settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -RestartCount 3 `
    -RestartInterval (New-TimeSpan -Minutes 5)

#------------------------------------------------------------------------------
# ENREGISTREMENT DE LA TÂCHE
#------------------------------------------------------------------------------

Register-ScheduledTask `
    -TaskName $NomTache `
    -Description $Description `
    -Action $Action `
    -Trigger $Trigger `
    -Principal $Principal `
    -Settings $Settings

Write-Host ""
Write-Host "=============================================="
Write-Host " TÂCHE PLANIFIÉE CRÉÉE AVEC SUCCÈS"
Write-Host "=============================================="
Write-Host "Nom        : $NomTache"
Write-Host "Script     : $CheminScript"
Write-Host "Horaire    : Tous les jours à $HeureExecution"
Write-Host "Compte     : SYSTEM"
Write-Host "Privilège  : Administrateur"
Write-Host "=============================================="

#------------------------------------------------------------------------------
# AFFICHAGE DE LA TÂCHE
#------------------------------------------------------------------------------

Get-ScheduledTask -TaskName $NomTache

#------------------------------------------------------------------------------
# EXÉCUTER IMMÉDIATEMENT LA TÂCHE (OPTIONNEL)
#------------------------------------------------------------------------------

# Start-ScheduledTask -TaskName $NomTache

#------------------------------------------------------------------------------
# ARRÊTER LA TÂCHE (OPTIONNEL)
#------------------------------------------------------------------------------

# Stop-ScheduledTask -TaskName $NomTache

#------------------------------------------------------------------------------
# DÉSACTIVER LA TÂCHE (OPTIONNEL)
#------------------------------------------------------------------------------

# Disable-ScheduledTask -TaskName $NomTache

#------------------------------------------------------------------------------
# RÉACTIVER LA TÂCHE (OPTIONNEL)
#------------------------------------------------------------------------------

# Enable-ScheduledTask -TaskName $NomTache

#------------------------------------------------------------------------------
# SUPPRIMER LA TÂCHE (OPTIONNEL)
#------------------------------------------------------------------------------

# Unregister-ScheduledTask `
#     -TaskName $NomTache `
#     -Confirm:$false
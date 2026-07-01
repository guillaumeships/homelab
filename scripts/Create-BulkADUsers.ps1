<#
.SYNOPSIS
    Crée des comptes Active Directory en masse dans une OU cible.

.DESCRIPTION
    Démontre le provisionnement automatisé de comptes AD.
    Le mot de passe n'est jamais codé en dur : il est demandé une fois
    à l'exécution (SecureString), conformément aux bonnes pratiques.

.EXAMPLE
    .\Create-BulkADUsers.ps1 -Count 10 -OUPath "OU=Utilisateurs,OU=lab,DC=lab,DC=local"

.NOTES
    Homelab - Guillaume Thomas
    À exécuter sur un contrôleur de domaine avec le module ActiveDirectory.
#>

param(
    [int]$Count = 10,
    [string]$OUPath = "OU=Utilisateurs,OU=lab,DC=lab,DC=local",
    [string]$Domain = "lab.local"
)

# Import du module AD (présent sur un DC ou avec les RSAT)
Import-Module ActiveDirectory -ErrorAction Stop

# Le mot de passe est saisi à l'exécution, jamais stocké dans le script
$SecurePass = Read-Host -Prompt "Mot de passe initial des comptes" -AsSecureString

Write-Host "Création de $Count comptes dans $OUPath ..." -ForegroundColor Cyan

1..$Count | ForEach-Object {
    $login = "tuser$_"
    try {
        New-ADUser `
            -Name              "Test User $_" `
            -SamAccountName    $login `
            -UserPrincipalName "$login@$Domain" `
            -Path              $OUPath `
            -AccountPassword   $SecurePass `
            -Enabled           $true `
            -ErrorAction       Stop

        Write-Host "  [OK]  $login créé" -ForegroundColor Green
    }
    catch {
        Write-Host "  [ERREUR] $login : $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "Terminé." -ForegroundColor Cyan

<#
    Suppression en masse (à décommenter si besoin) :
    Réflexe de sécurité : toujours lister (Get) avant de supprimer (Remove).

    Get-ADUser -Filter "Name -like 'Test User *'" | Select-Object Name, SamAccountName
    # Vérifier la liste ci-dessus AVANT de lancer la suppression :
    # Get-ADUser -Filter "Name -like 'Test User *'" | Remove-ADUser -Confirm:$false
#>

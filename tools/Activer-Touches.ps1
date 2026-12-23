<#
.SYNOPSIS
Active les touches 1 à 0 pendant le choix d'un piratage rapide, sur PC.
.DESCRIPTION
Le jeu n'écoute que les touches 1 et 3 pendant que la liste des piratages est ouverte. Ce script ajoute une ligne à
r6\config\inputContexts.xml pour qu'il écoute aussi les autres. Le relancer après une mise à jour du jeu.
.PARAMETER Jeu
Dossier du jeu.
.PARAMETER Retirer
Enlève la ligne ajoutée.
#>
param([Parameter(Mandatory)][string]$Jeu, [switch]$Retirer)
$ErrorActionPreference = 'Stop'
$fichier = Join-Path $Jeu 'r6\config\inputContexts.xml'
if (-not (Test-Path $fichier)) { throw "Fichier introuvable : $fichier" }
$encodage = [Text.UTF8Encoding]::new($false)
$texte = [IO.File]::ReadAllText($fichier, $encodage)
$present = '(?<debut><context name="UI_QuickHackPanel"\s*>)\s*<include name="UI_Keyboard_Numbers" />'
if ($Retirer) {
    if ($texte -notmatch $present) { Write-Host 'Rien à enlever.'; return }
    $nouveau = [regex]::Replace($texte, $present, '${debut}')
} else {
    if ($texte -match $present) { Write-Host 'Les touches sont déjà actives.'; return }
    $debut = [regex]'(<context name="UI_QuickHackPanel"\s*>)(\r?\n)'
    if ($debut.Matches($texte).Count -ne 1) { throw 'Le fichier du jeu a changé de forme : rien n''a été modifié.' }
    $nouveau = $debut.Replace($texte, "`$1`$2`t`t<include name=`"UI_Keyboard_Numbers`" />`$2", 1)
}
[void][xml]$nouveau
[IO.File]::WriteAllText($fichier, $nouveau, $encodage)
Write-Host $(if ($Retirer) { 'Ligne enlevée.' } else { 'Touches 1 à 0 activées.' })

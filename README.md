# Quickhacks

Tri des piratages rapides et raccourcis au clavier et à la manette dans Cyberpunk 2077.

> En préparation : aucune version n'est encore disponible.

## Fonctionnalités

- Affiche les piratages rapides dans l'ordre des emplacements de la cyberconsole, au lieu de l'ordre inversé du jeu
- Lance directement le programme d'un emplacement pendant le scan : touches 1 à 8 au clavier, R1 et un bouton à la manette
- Chaque raccourci se règle en appuyant sur la touche ou le bouton voulu, ou se désactive, emplacement par emplacement
- L'ordre d'origine du jeu reste disponible

Tout se règle dans [Settings Hub](https://github.com/jrmbbch/Cyberpunk2077.SettingsHub).

## Raccourcis par défaut

| Emplacement | Clavier | PlayStation | Autres manettes |
| --- | --- | --- | --- |
| 1 | 1 | R1 + ✕ | RB + A |
| 2 | 2 | R1 + ○ | RB + B |
| 3 | 3 | R1 + □ | RB + X |
| 4 | 4 | R1 + △ | RB + Y |
| 5 | 5 | R1 + ↑ | RB + ↑ |
| 6 | 6 | R1 + → | RB + → |
| 7 | 7 | R1 + ↓ | RB + ↓ |
| 8 | 8 | R1 + ← | RB + ← |

R1 seul change toujours d'onglet dans le scan, mais au moment où il est relâché.

## Touches du clavier sur PC

Pendant le choix d'un piratage, le jeu n'écoute que les touches 1 et 3, qui changent de cible. Pour les autres, une ligne doit être ajoutée à un fichier du jeu, ce qu'un mod ne peut pas faire. Ce script l'ajoute, et `-Retirer` l'enlève :

    tools\Activer-Touches.ps1 -Jeu "<dossier du jeu>"

Le relancer après une mise à jour du jeu. Une fois les touches actives, 1 et 3 lancent leur programme au lieu de changer de cible ; les désactiver dans les réglages rétablit le changement de cible. Sans cette ligne, 1 et 3 gardent leur rôle d'origine et les raccourcis du clavier restent sans effet.

Les raccourcis du clavier n'apparaissent pas dans les réglages sur console, où ce fichier ne peut pas être modifié, ni sur PC quand aucun clavier n'est branché.

## Effet sur les sauvegardes

Les réglages modifiés sont enregistrés avec la partie, sous des noms commençant par `quickhacks_`. Le mod peut être retiré à tout moment.

## Plateformes visées

PC, Mac, PlayStation 5, Xbox Series X|S et Nintendo Switch 2, par mod.io, avec Cyberpunk 2077 2.5 ou plus récent.

## Prérequis

Aucun. Settings Hub est nécessaire pour changer les réglages. Quickhacks suit le format d'échange d'[EasyModSettings](https://github.com/Avi6481/EasyModSettings) (Avi, licence MIT).

## Licence

[MIT](LICENSE). Mod non officiel, sans lien avec CD PROJEKT RED.

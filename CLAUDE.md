# Consignes : Quickhack Order

Tri des piratages rapides dans Cyberpunk 2077.

## Propre à ce mod

- L'ordre du jeu vient de `QuickhackModule.SortCommandPriority`, qui parcourt la liste à l'envers. Le mod réordonne son résultat selon `AttachmentSlots.CyberdeckProgram1` à `8` (8 emplacements au plus).
- Trier sans retirer, ajouter ni dupliquer un piratage.
- Aucun réglage : installer le mod, c'est vouloir cet ordre.
- Aucun raccourci ni changement de commande : à la manette, tous les boutons ont déjà un rôle pendant la liste ; au clavier, il faut modifier un fichier du jeu, ce qu'une installation par mod.io ne permet pas.

## Langues

- Le mod n'affiche aucun texte. S'il en faut un, le traduire dans les 19 langues du jeu et reprendre d'un autre mod `Verifier-Langues.ps1` et son contrôle GitHub.
- Page mod.io : dans toutes les langues du jeu que mod.io accepte.

## Plateformes

- Un même code pour PC, Mac, PlayStation 5, Xbox Series X|S et Nintendo Switch 2, publié par mod.io.
- Uniquement des scripts REDmod (`.script`). Aucune dépendance à RED4ext, redscript, Cyber Engine Tweaks, TweakXL, ArchiveXL ou Codeware : ces outils n'existent pas sur console.
- Toute fonction doit être utilisable entièrement à la manette.
- Essais faits sur PC, PlayStation 5 et Switch 2. Xbox et Mac sont publiés sans essai : le préciser sur la page du mod.

## Compilation et pièges

- Seuls les fichiers `.script` sont compilés. Le compilateur ignore les `.reds` en annonçant tout de même un succès : compiler aussi un témoin volontairement faux, qui doit échouer.
- Préférer `@wrapMethod` à `@replaceMethod`, pour cohabiter avec les autres mods. Dans une méthode enveloppée, l'originale s'appelle par son propre nom, et les membres s'atteignent par `this.`.
- Prendre la `GameInstance` sur un objet du jeu (`player.GetGame()`). `GetGameInstance()` échoue sans message depuis un contrôleur d'interface ou un `ScriptableSystem` ajouté par un mod.
- `StrReplaceAll` modifie aussi le texte passé en premier argument (constaté en jeu) : ne jamais lui donner une variable réutilisée ensuite, et se méfier de même de `StrReplace`.
- `GetPlayerControlledObject()` peut être vide au menu principal : toujours vérifier l'objet avant de s'en servir.
- Une fonction de tableau s'appelle sur une variable, pas sur le résultat d'une fonction.
- Préfixer par le nom du mod les classes, méthodes et champs ajoutés, ainsi que les noms de fichiers : deux mods ne doivent pas se heurter.
- `ScriptLogError` écrit dans `ScriptLogger.log` avec l'option `-logScripts` ; `FTLogWarning` n'y écrit rien. Retirer les traces d'essai avant une version.
- Essai local : option `-LoadScriptMods`, un dossier par mod dans `r6\c77\<Mod>`, contenant `about.json` et `r6\cache\final.redscripts` avec son `.h64`.

## Respect de la partie du joueur

- Aucun objet du joueur n'est détruit ou perdu par erreur : en cas de doute, ne rien faire.
- Ne jamais toucher aux objets de quête ni agir pendant un dialogue, une scène, une danse sensorielle, le mode photo ou une séquence avec Johnny.
- Pas de traitement à chaque image : réagir à un événement du jeu, ou espacer les vérifications.
- Le mod peut être retiré sans casser une sauvegarde. Indiquer dans le README ce qu'il y enregistre.

## Sources d'autres mods

- Chercher un exemple public avant de multiplier les essais en jeu.
- Vérifier la licence avant toute reprise. Sans licence libre, étudier seulement le principe et écrire son propre code. Les mods publiés sur Nexus n'autorisent pas la reprise sauf mention contraire.
- Pour du code sous licence MIT, conserver la mention de droit d'auteur et citer le projet dans le README.

## Livraison

- Une version doit pouvoir être refaite à partir du seul dépôt : archive par `tools/Creer-Archive.ps1`, page mod.io (image, description, fiche) dans `modio/`, à tenir à jour avant le tag.
- Compiler, essayer en jeu, puis seulement annoncer qu'une fonction marche. Dire ce qui n'a pas été essayé.
- Tenir à jour `CHANGELOG.md` sous « Non publié » et le README dans le même commit que le changement.
- Publier sur mod.io ou pousser sur GitHub seulement après accord explicite.

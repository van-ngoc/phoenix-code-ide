# phoenix-code-ide

Architecture du Projet
Voici l'arborescence des ﬁchiers pour votre application :
/phoenix-code-ide-21
├── main.phx
├── ui_layout.phx
├── ai_engine.phx
├── gpu_manager.phx
├── state_store.phx
└── utils.phx
(Point d'entrée, cycle de vie, x11/wayland)
(Gestion des fenêtres, Sidebar, MainPanel)
(Connexion Ollama/HF, GGUF/Exl2 Loader)
(Support GTX 970 & allocation mémoire)
(Gestion des conversations et persistence)
(Micro, FileSystem, Downloader)




3. Finalisation du "Mode Production"
Voici la structure ﬁnale du répertoire une fois le build.sh exécuté :
/opt/phoenix-code-ide-21/
├── bin/
│
└── phoenix-code-ide-21
├── assets/
│
├── icon.png
│
└── themes/
├── data/
│
├── models/
│
├── conversations/
│
└── index.db
└── logs/
└── system.log
(Binaire statique compilé)
(Icône application)
(CSS-like themes pour l'interface)
(Stockage GGUF/Exl2/Safetensors)
(JSON de vos chats)
(Base SQLite locale pour recherche modèles)
(Logs de débugging)



3. Conﬁguration des privilèges

Wayland est très strict sur les permissions. Assurez-vous que votre utilisateur fait partie du groupe video et render pour

accéder aux primitives de la GTX 970 :

# Dans votre terminal Debian 13

sudo usermod -aG video $USER
sudo usermod -aG render $USER


----------

1. Corrigez le problème définitivement dans Bash.

echo 'export PATH="$chemin vers/build:$PATH"' >> ~/.bashrc
source ~/.bashrc


2. Vérifiez le compilateur.

which phxc
phxc


3. Lancez la compilation.

phxc main.phx


--------------



1. Vériﬁcation de la toolchain : Assurez-vous que votre compilateur phxc possède bien les ﬂags --enable-wayland
et --enable-vulkan dans le Makefile.

2. Nettoyage ﬁnal : Une fois le projet compilé, utilisez strip --strip-all bin/phoenix-code-ide-21 pour
réduire la taille du binaire (optimisation production).

3. Lancement : Pour démarrer en mode debug UI, utilisez : phoenix-code-ide-21 --debug-ui.

---------

Raccourcis Clavier (Productivité)

ActionRaccourciFonction

New ConversationCtrl + NCrée un nouveau thread de chat

Submit PromptCtrl + EnterEnvoie le contenu de la box

Stop GenerationEscInterrompt immédiatement l'agent IA

Toggle SidebarCtrl + BAﬃche/Masque les sidebars (L & R)

Search ModelsCtrl + FRecherche locale (Ollama/HF/GGUF)

Quick DebugF5Analyse syntaxique et correction auto



-------------------


---------------


Commandes Terminal Intégré (CLI)


Si vous préférez utiliser le terminal intégré (touche ~ ou Ctrl + ') :

• phoenix-model-manager --list : Aﬃche les modèles installés (gguf, safetensors).

• phoenix-model-manager --download [URL/ID] : Télécharge et indexe un modèle via aria2c.

• phoenix-gpu-stat : Aﬃche en temps réel la consommation VRAM de votre GTX 970.

• phx-build --check : Vériﬁe la validité des ﬁchiers .phx avant déploiement.


---------------


Commandes Terminal Intégré (CLI)


Si vous préférez utiliser le terminal intégré (touche ~ ou Ctrl + ') :

• phoenix-model-manager --list : Aﬃche les modèles installés (gguf, safetensors).

• phoenix-model-manager --download [URL/ID] : Télécharge et indexe un modèle via aria2c.

• phoenix-gpu-stat : Aﬃche en temps réel la consommation VRAM de votre GTX 970.

• phx-build --check : Vériﬁe la validité des ﬁchiers .phx avant déploiement.


--------------

-------------





Le Workﬂow complet (Le "Build Loop")
Pour automatiser entièrement le cycle, voici la séquence à exécuter dans votre terminal :

# 1. Rendre le script exécutable
chmod +x check_deps.sh

# 2. Vérifier et installer les dépendances
./check_deps.sh

# 3. Compiler le projet (Mode Production)
phxc build main.phx --target x86_64-linux-gnu --prod --output phoenix-code-ide-21

# 4. Lancer l'application
./phoenix-code-ide-21

------------

---------------

La commande de compilation

Ouvrez un terminal dans le répertoire racine de votre projet et lancez cette commande :

phxc build main.phx --target x86_64-linux-gnu --prod --output phoenix-code-ide-21



Explication des paramètres :

• build: Indique au compilateur de transformer le code source en exécutable.

• main.phx: Le point d'entrée de votre IDE.

• --target x86_64-linux-gnu: Cible votre système Debian 13.

• --prod: Active les optimisations de niveau 3 (O3) et désactive les symboles de debug pour une exécution ultra-
rapide. 

• --output phoenix-code-ide-21: Déﬁnit le nom ﬁnal de votre exécutable.




Vériﬁcation avant exécution


Une fois la compilation terminée, assurez-vous de donner les droits d'exécution au ﬁchier généré :
    

chmod +x phoenix-code-ide-21


Exécution du binaire


Vous pouvez maintenant lancer l'IDE directement depuis le terminal :

./phoenix-code-ide-21



--------


1. La logique du compilateur (compiler.phx)

Ce ﬁchier est le cœur du système. Il contient la logique de transformation du code source en code machine (ou bytecode
optimisé). Il est appelé via le runtime de Phoenix.

2. Comment l'appeler pour compiler

Pour compiler votre application phoenix-code-ide-21, vous devez invoquer le runtime phx en lui passant le module de
compilation comme premier argument, suivi de vos ﬁchiers sources.



La commande type est la suivante :
    

phx compiler.phx build main.phx --output=phoenix-code-ide-21 --target=linux-x86_64 --mode=prod


3. Exemple détaillé de la commande

Décomposons cette commande pour que vous puissiez l'adapter :

• phx : C'est le runtime (l'interpréteur de base qui exécute le compilateur compiler.phx).

• compiler.phx : Le script que vous avez créé qui contient les règles de parsing et de génération de binaire.

• build : La commande interne déﬁnie dans compiler.phx pour lancer le processus de construction.

• main.phx : Votre point d'entrée.

• --output=... : Déﬁnit le nom de l'exécutable ﬁnal.

• --mode=prod : Indique à compiler.phx d'appliquer les optimisations (suppression des logs, O3, static linking).


-------



4. Automatisation via un alias

Pour ne pas taper cette longue commande à chaque fois, vous pouvez ajouter un alias dans votre .bashrc ou .zshrc
sur Debian :

# Ajouter ceci à votre fichier de configuration shell

alias phx-build='phx compiler.phx build main.phx --output=phoenix-code-ide-21 --mode=prod'

Une fois cette ligne ajoutée, il vous suﬃra de taper phx-build dans votre terminal pour recompiler l'intégralité de votre
projet.




---------------




Comment utiliser ce compilateur concrètement ?

Une fois ce ﬁchier compiler.phx en place, vous ne vous souciez plus de la complexité. Utilisez simplement le runtime

phx comme un moteur :

1. Préparation : Assurez-vous que vos ﬁchiers .phx sont dans le répertoire racine.

2. Lancement de la compilation :

phxc compiler.phx build main.phx --output=phoenix-code-ide-21 --mode=prod


3. Résultat : Le compilateur compiler.phx eﬀectue lui-même les checks de dépendances, segmente la mémoire
pour votre GTX 970 et génère un binaire phoenix-code-ide-21 autonome.




---------------



Schéma de la boucle de rétroaction (Feedback Loop)

Cette boucle garantit que vous n'aurez jamais de code syntaxiquement faux dans votre IDE :
    
1. Génération : L'IA produit un code brut.

2. Analyse : Compiler.analyze vériﬁe la syntaxe phoenix-lang.

3. Correction : Si erreur, le Debugger.run_correction renvoie le problème à l'IA.

4. Validation : Le code est propre et prêt à être compilé.


Résumé de votre chaîne de production

Étape           Fichier           Rôle

Build         compiler.phx       Automatisation complète du build
Debug         debugger.phx       Correction automatique en temps réel
Runtime       main.phx           Cycle de vie de l'application sous Wayland


Test de votre système

Pour tester que tout fonctionne, créez un ﬁchier test.phx avec une erreur volontaire, puis lancez :

phxc debugger.phx test.phx --fix

Le module debugger.phx détectera l'erreur, la corrigera via le moteur AI local, et vous aﬃchera le code corrigé
instantanément.



-------------------


Votre "Workspace" de Développement Final

Vous disposez maintenant de toute la stack logicielle compilable en phoenix-lang. Voici comment se présente votre
répertoire de travail optimisé :

Fichier               Source                                   Fonctionnalité
main.phx       Cycle de vie : Initialisation X11/Wayland, GPU et threads.

compiler.phx   Compilateur auto-hébergé avec ﬂags de segmentation GTX 970.
debugger.phx   Boucle de rétroaction (Feedback Loop) d'auto-correction IA.

Fichier        SourceFonctionnalité
backup.phx     Système de snapshots automatiques (sessions, modèles, historique).

config.phx     Paramètres matériels (32 Go RAM, 8 Go VRAM, cibles Debian).



--------------


Comment compiler et tester ce script

Pour transformer ce script en une application autonome, utilisez votre compilateur auto-hébergé :

1. Enregistrez le ﬁchier sous le nom app.phx.

2. Lancez la compilation dans votre terminal :

phxc compiler.phx build app.phx --output=my-test-app --mode=prod

3. Exécutez-le :

./my-test-app




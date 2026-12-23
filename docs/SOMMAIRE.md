# Sommaire général du wiki

> Page générée par `scripts/Build-Sommaire.ps1` (configuration : `scripts/sommaire.json`). Chaque page possède aussi son propre sommaire en tête. Retour à la [carte rapide du README](../README.md).

## Démarrer

Installer le wiki, le donner à un assistant, vérifier qu'il applique les règles.

- [README : installation, utilisation, carte rapide](../README.md) : Point d'entrée : prérequis, installation, variables, dépannage, carte « je cherche → je vais là ».
  - [Installation et utilisation (n'importe qui, n'importe quel appareil)](../README.md#installation-et-utilisation-nimporte-qui-nimporte-quel-appareil)
  - [Carte rapide (je cherche → je vais là)](../README.md#carte-rapide-je-cherche--je-vais-là)
  - [Arborescence](../README.md#arborescence)
  - [Format d'un fichier de `sources/`](../README.md#format-dun-fichier-de-sources)
- [Assistant, tests et automatisation](assistant/ASSISTANT-ET-AUTOMATISATION.md) : Texte à coller dans claude.ai, prompts de test avec grille, automatisation GitHub Actions et routine cloud.
  - [Partie 1 : donner le wiki à n'importe quel chat Claude](assistant/ASSISTANT-ET-AUTOMATISATION.md#partie-1--donner-le-wiki-à-nimporte-quel-chat-claude)
  - [Partie 2 : tester que l'assistant applique les règles](assistant/ASSISTANT-ET-AUTOMATISATION.md#partie-2--tester-que-lassistant-applique-les-règles)
  - [Partie 3 : faire tourner le wiki depuis n'importe quel appareil](assistant/ASSISTANT-ET-AUTOMATISATION.md#partie-3--faire-tourner-le-wiki-depuis-nimporte-quel-appareil)
- [Prompt système du projet](assistant/PROMPT-SYSTEME.md) : Règles de lecture, de vérification et de mise à jour appliquées par l'assistant.
  - [0. Workflow obligatoire quand tu crées ou modifies du code](assistant/PROMPT-SYSTEME.md#0-workflow-obligatoire-quand-tu-crées-ou-modifies-du-code)
  - [Contexte du dépôt](assistant/PROMPT-SYSTEME.md#contexte-du-dépôt)
  - [1. Où lire (dans cet ordre)](assistant/PROMPT-SYSTEME.md#1-où-lire-dans-cet-ordre)
  - [2. Règles de réponse](assistant/PROMPT-SYSTEME.md#2-règles-de-réponse)
  - [3. Vérifier à chaque fois (checklist avant de répondre)](assistant/PROMPT-SYSTEME.md#3-vérifier-à-chaque-fois-checklist-avant-de-répondre)
  - [4. Mise à jour automatique depuis job-i.fr](assistant/PROMPT-SYSTEME.md#4-mise-à-jour-automatique-depuis-job-ifr)
  - [5. Interdits](assistant/PROMPT-SYSTEME.md#5-interdits)
- [CLAUDE.md : instructions chargées par Claude Code](../CLAUDE.md) : Workflow obligatoire, rigueur de lecture, sources (wiki, job-i.fr, ibm.com), remontée automatique.
  - [0. Workflow obligatoire quand tu crées ou modifies du code](../CLAUDE.md#0-workflow-obligatoire-quand-tu-crées-ou-modifies-du-code)
  - [0 bis. Rigueur de lecture et de vérification (obligatoire, ajoutée après un écart constaté)](../CLAUDE.md#0-bis-rigueur-de-lecture-et-de-vérification-obligatoire-ajoutée-après-un-écart-constaté)
  - [1. Où lire (dans cet ordre)](../CLAUDE.md#1-où-lire-dans-cet-ordre)
  - [2. Règles de réponse](../CLAUDE.md#2-règles-de-réponse)
  - [3. Vérifier à chaque fois (checklist avant de répondre)](../CLAUDE.md#3-vérifier-à-chaque-fois-checklist-avant-de-répondre)
  - [4. Mise à jour depuis job-i.fr](../CLAUDE.md#4-mise-à-jour-depuis-job-ifr)
  - [5. Contributions des collaborateurs (à chaque merge)](../CLAUDE.md#5-contributions-des-collaborateurs-à-chaque-merge)
  - [6. Documents ajoutés : évaluation automatique de pertinence](../CLAUDE.md#6-documents-ajoutés--évaluation-automatique-de-pertinence)
  - [7. Interdits](../CLAUDE.md#7-interdits)
  - [8. Remontée automatique au wiki (sans attendre qu'on te le demande)](../CLAUDE.md#8-remontée-automatique-au-wiki-sans-attendre-quon-te-le-demande)

## Formation (plan en 14 parties)

Le dépôt suit le plan de la formation : un fichier Markdown par grande partie.

- [Index de la formation (14 parties)](formation/README.md) : Un fichier par grande partie ; sections et sujets, avec accès par mot-clé.
- [Partie 01 : Organisation de l'IBM i : objets, travaux, impressions, sécurité, sauvegardes](formation/01-organisation-ibm-i.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 02 : Db2 for i : PF, LF, contraintes, RCAC, journalisation](formation/02-db2-for-i.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 03 : Outils traditionnels (SEU, PDM, SDA...) et modernes (RDi, VS Code)](formation/03-outils-de-developpement.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 04 : Langage de contrôle CL](formation/04-langage-de-controle-cl.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 05 : SQL sur IBM i](formation/05-sql.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 06 : RPG III : spécifications, cycle, codes opérations, fichiers, sous-fichiers](formation/06-rpg-iii.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 07 : RPG IV : spécifications, types, BIF, erreurs](formation/07-rpg-iv.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 08 : RPG full free : syntaxe, conversion, données modernes](formation/08-rpg-free.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 09 : SQL embarqué en RPG](formation/09-sql-embarque.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 10 : ILE : modules, programmes de service, débogage, journalisation](formation/10-ile.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 11 : Modernisation et maintenance de code existant](formation/11-modernisation-et-maintenance.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 12 : IA et assistants de développement](formation/12-ia-et-assistants.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 13 : Web services et API (REST, JSON, XML, IWS)](formation/13-web-services-et-api.md) : Plan détaillé, pages job-i, pistes IBM.
- [Partie 14 : Projet en immersion](formation/14-projet-en-immersion.md) : Plan détaillé, pages job-i, pistes IBM.

## Fiches mémo (source : job-i.fr)

Syntaxe, commandes et concepts IBM i, avec une zone « Mes exemples » par fiche.

- [Index des fiches](cheatsheets/README.md) : Liste des fiches et correspondance avec job-i.fr.
- [01 Comprendre IBM i](cheatsheets/01-comprendre-ibm-i.md) : Objets, ILE, travaux, profils, sécurité, PTF, performances.
  - [AS/400 et IBM i  (source, découverte)](cheatsheets/01-comprendre-ibm-i.md#as400-et-ibm-i--source-découverte)
  - [Objets  (source)](cheatsheets/01-comprendre-ibm-i.md#objets--source)
  - [ILE  (source)](cheatsheets/01-comprendre-ibm-i.md#ile--source)
  - [Travaux et sous-systèmes  (source)](cheatsheets/01-comprendre-ibm-i.md#travaux-et-sous-systèmes--source)
  - [Profils et droits  (source)](cheatsheets/01-comprendre-ibm-i.md#profils-et-droits--source)
  - [Sécurité  (source)](cheatsheets/01-comprendre-ibm-i.md#sécurité--source)
  - [PTF  (source)](cheatsheets/01-comprendre-ibm-i.md#ptf--source)
  - [Performances  (source)](cheatsheets/01-comprendre-ibm-i.md#performances--source)
  - [Navigator for i  (source)](cheatsheets/01-comprendre-ibm-i.md#navigator-for-i--source)
  - [Certificat SSL/TLS  (source)](cheatsheets/01-comprendre-ibm-i.md#certificat-ssltls--source)
  - [Mes exemples](cheatsheets/01-comprendre-ibm-i.md#mes-exemples)
- [02 Référence système](cheatsheets/02-reference-systeme.md) : Commandes CL, messages CPF/MCH, valeurs système.
  - [Commandes CL  (source) — 1 830 fiches](cheatsheets/02-reference-systeme.md#commandes-cl--source--1-830-fiches)
  - [Messages  (source) — 13 213 messages CPF / MCH (107 fiches « Comment s'en sortir »)](cheatsheets/02-reference-systeme.md#messages--source--13-213-messages-cpf--mch-107-fiches--comment-sen-sortir-)
  - [Valeurs système  (source) — 158 valeurs (7.5)](cheatsheets/02-reference-systeme.md#valeurs-système--source--158-valeurs-75)
  - [Mes exemples](cheatsheets/02-reference-systeme.md#mes-exemples)
- [03 RPG par version](cheatsheets/03-rpg-par-version.md) : RPG III, IV colonné, full free, PR/PI, sous-fichiers, DTAARA, API.
  - [Quelle version ?](cheatsheets/03-rpg-par-version.md#quelle-version-)
  - [RPG III  (source, codes opération)](cheatsheets/03-rpg-par-version.md#rpg-iii--source-codes-opération)
  - [Instructions RPG IV full free  (source)](cheatsheets/03-rpg-par-version.md#instructions-rpg-iv-full-free--source)
  - [Fonctions intégrées  (source)](cheatsheets/03-rpg-par-version.md#fonctions-intégrées--source)
  - [Cycle GAP  (source)](cheatsheets/03-rpg-par-version.md#cycle-gap--source)
  - [Constantes figuratives  (source)](cheatsheets/03-rpg-par-version.md#constantes-figuratives--source)
  - [Codes et mots d'édition  (source)](cheatsheets/03-rpg-par-version.md#codes-et-mots-dédition--source)
  - [Prototypes PR / PI  (source)](cheatsheets/03-rpg-par-version.md#prototypes-pr--pi--source)
  - [Sous-fichiers  (source)](cheatsheets/03-rpg-par-version.md#sous-fichiers--source)
  - [Zones de données  (source)](cheatsheets/03-rpg-par-version.md#zones-de-données--source)
  - [API système  (source)](cheatsheets/03-rpg-par-version.md#api-système--source)
  - [Mes exemples](cheatsheets/03-rpg-par-version.md#mes-exemples)
- [04 Db2 for i et SQL](cheatsheets/04-db2-for-i-et-sql.md) : PF, LF, services SQL, recettes, Node.js.
  - [Fichier physique (PF)  (source)](cheatsheets/04-db2-for-i-et-sql.md#fichier-physique-pf--source)
  - [Fichier logique (LF)  (source)](cheatsheets/04-db2-for-i-et-sql.md#fichier-logique-lf--source)
  - [Services SQL  (source) — 390 services](cheatsheets/04-db2-for-i-et-sql.md#services-sql--source--390-services)
  - [Recettes SQL d'exploitation  (source) — 36 recettes en lecture seule](cheatsheets/04-db2-for-i-et-sql.md#recettes-sql-dexploitation--source--36-recettes-en-lecture-seule)
  - [Node.js + Db2 for i  (source)](cheatsheets/04-db2-for-i-et-sql.md#nodejs--db2-for-i--source)
  - [Mes exemples](cheatsheets/04-db2-for-i-et-sql.md#mes-exemples)
- [05 Emploi et formation](cheatsheets/05-emploi-et-formation.md) : Se former, offres, structure de job-i.fr.
  - [Offres d'emploi  (toutes, par département)](cheatsheets/05-emploi-et-formation.md#offres-demploi--toutes-par-département)
  - [Se former  (source)](cheatsheets/05-emploi-et-formation.md#se-former--source)
  - [Structure du site (pour retrouver une fiche)](cheatsheets/05-emploi-et-formation.md#structure-du-site-pour-retrouver-une-fiche)
  - [Mes exemples](cheatsheets/05-emploi-et-formation.md#mes-exemples)
- [06 Cycle RPG et sous-routines](cheatsheets/06-cycle-rpg-et-sous-routines.md) : Cycle GAP, BEGSR/EXSR, exemples personnels.
  - [Le cycle RPG  (source)](cheatsheets/06-cycle-rpg-et-sous-routines.md#le-cycle-rpg--source)
  - [Sous-routines BEGSR / ENDSR / EXSR  (source)](cheatsheets/06-cycle-rpg-et-sous-routines.md#sous-routines-begsr--endsr--exsr--source)
  - [Mes exemples](cheatsheets/06-cycle-rpg-et-sous-routines.md#mes-exemples)
- [07 SQL embarqué en RPG](cheatsheets/07-sql-embarque-en-rpg.md) : Curseur, SQLCODE, CRTSQLRPGI, RUNSQL, RUNSQLSTM.
  - [Compiler un source RPG contenant du SQL : CRTSQLRPGI  (source)](cheatsheets/07-sql-embarque-en-rpg.md#compiler-un-source-rpg-contenant-du-sql--crtsqlrpgi--source)
  - [Exécuter une instruction SQL : RUNSQL  (source)](cheatsheets/07-sql-embarque-en-rpg.md#exécuter-une-instruction-sql--runsql--source)
  - [Exécuter un script SQL : RUNSQLSTM  (source)](cheatsheets/07-sql-embarque-en-rpg.md#exécuter-un-script-sql--runsqlstm--source)
  - [Mes exemples](cheatsheets/07-sql-embarque-en-rpg.md#mes-exemples)
- [08 Impression et fichiers imprimante](cheatsheets/08-impression-et-printer-ibm-i.md) : Fichiers imprimante, spools, OUTQ, exemple validé en full free.
  - [Spools et files de sortie (OUTQ)  (source)](cheatsheets/08-impression-et-printer-ibm-i.md#spools-et-files-de-sortie-outq--source)
  - [Créer un fichier imprimante : CRTPRTF  (source)](cheatsheets/08-impression-et-printer-ibm-i.md#créer-un-fichier-imprimante--crtprtf--source)
  - [Substituer un fichier imprimante : OVRPRTF  (source)](cheatsheets/08-impression-et-printer-ibm-i.md#substituer-un-fichier-imprimante--ovrprtf--source)
  - [Copier un spool : CPYSPLF  (source)](cheatsheets/08-impression-et-printer-ibm-i.md#copier-un-spool--cpysplf--source)
  - [Mes exemples](cheatsheets/08-impression-et-printer-ibm-i.md#mes-exemples)

## RPG : cycle et impression

Cours du cycle, passage au full free, impression et PRTCTL (sujets regroupés).

- [Cycle RPG III : cours, exemples, passage au full free](guides/CYCLE-RPG.md) : 7 étapes, indicateurs, ruptures, spécification O, rapprochement, table de correspondance vers le full free, série de 14 programmes progressifs.
  - [Partie 1 : cours du cycle RPG III et exemples](guides/CYCLE-RPG.md#partie-1--cours-du-cycle-rpg-iii-et-exemples)
  - [Partie 2 : du cycle RPG III au full free (table de correspondance)](guides/CYCLE-RPG.md#partie-2--du-cycle-rpg-iii-au-full-free-table-de-correspondance)
  - [Partie 3 : série de 14 programmes progressifs (corrigé, pesées de collecte)](guides/CYCLE-RPG.md#partie-3--série-de-14-programmes-progressifs-corrigé-pesées-de-collecte)
- [Impression en RPG : état à cycle et PRTCTL](guides/IMPRESSION-RPG.md) : Retour d'expérience (spools mesurés), version validée, dispositions PRTCTL officielles.
  - [Partie 1 : réécrire un état à cycle en full free (retour d'expérience)](guides/IMPRESSION-RPG.md#partie-1--réécrire-un-état-à-cycle-en-full-free-retour-dexpérience)
  - [Partie 2 : PRTCTL, contrôle dynamique d'impression](guides/IMPRESSION-RPG.md#partie-2--prtctl-contrôle-dynamique-dimpression)
- [Exemples de cycle dans le code des bibliothèques](exemples/CYCLE-GAP-EXEMPLES.md) : Sources avec fichier primaire, L1-L9, 1P, OF (généré).
- [Dossier des exemples (RPG, DDS)](guides/exemples-cycle/) : CYCLEQSYS (validé), CYCLEIMP + CYCLEPRT, CYCLEPRTCTL, CYCLETOTO, SQLIMPRIME (SQL embarqué), RUPT0 à RUPT2, et pesees/ (série CYC01 à CYC14 sur le cycle).

## SQL avancé et services web

JSON, écriture IFS, FETCH multi-lignes, architecture ILE (modules, programme de service) et services REST IWS.

- [SQL avancé : JSON, IFS, SQL embarqué](guides/SQL-AVANCE.md) : JSON_OBJECT, JSON_ARRAYAGG, QSYS2.IFS_WRITE_UTF8, FETCH multi-lignes (vérifié sur ibm.com 7.5).
  - [Partie 1 : SQL JSON (Db2 for i 7.5)](guides/SQL-AVANCE.md#partie-1--sql-json-db2-for-i-75)
  - [Partie 2 : écrire dans l'IFS depuis SQL (`QSYS2.IFS_WRITE_UTF8`)](guides/SQL-AVANCE.md#partie-2--écrire-dans-lifs-depuis-sql-qsys2ifs_write_utf8)
  - [Partie 3 : SQL embarqué en RPG (FETCH multi-lignes et options)](guides/SQL-AVANCE.md#partie-3--sql-embarqué-en-rpg-fetch-multi-lignes-et-options)
- [Architecture ILE et services REST (IWS)](guides/ILE-ET-SERVICES-WEB.md) : Modules NOMAIN, programme de service, source de liage, IWS REST (tutoriels 2015), droits.
  - [Partie 1 : modules, programme de service, source de liage](guides/ILE-ET-SERVICES-WEB.md#partie-1--modules-programme-de-service-source-de-liage)
  - [Partie 2 : services web REST avec Integrated Web Services (IWS)](guides/ILE-ET-SERVICES-WEB.md#partie-2--services-web-rest-avec-integrated-web-services-iws)
  - [Partie 3 : droits et exploitation d'un service IWS](guides/ILE-ET-SERVICES-WEB.md#partie-3--droits-et-exploitation-dun-service-iws)
  - [Partie 4 : mémo des commandes système (ILE, IWS, exploitation)](guides/ILE-ET-SERVICES-WEB.md#partie-4--mémo-des-commandes-système-ile-iws-exploitation)

## Énoncés de TP

Résumés anonymisés d'énoncés et d'examens.

- [Index des énoncés](enonces/README.md) : Un résumé par énoncé, id d'exercice, solutions du dépôt.
- [Analyse des énoncés](enonces/ANALYSE-ENONCES.md) : Thèmes récurrents et points de vigilance.
  - [1. Exercices sans solution dans le dépôt](enonces/ANALYSE-ENONCES.md#1-exercices-sans-solution-dans-le-dépôt)
  - [2. Notions requises par les énoncés](enonces/ANALYSE-ENONCES.md#2-notions-requises-par-les-énoncés)
  - [3. Limites et incohérences relevées](enonces/ANALYSE-ENONCES.md#3-limites-et-incohérences-relevées)

## Exemples de code réels

Code converti, comparaisons entre bibliothèques et contributions.

- [Index de toutes les sources](exemples/INDEX-SOURCES.md) : Un tableau par type de source (généré).
  - [Autres\Aide (3)](exemples/INDEX-SOURCES.md#autresaide-3)
  - [Autres\Commandes (5)](exemples/INDEX-SOURCES.md#autrescommandes-5)
  - [Autres\Panneaux-UIM (1)](exemples/INDEX-SOURCES.md#autrespanneaux-uim-1)
  - [Autres\Service-programs (25)](exemples/INDEX-SOURCES.md#autresservice-programs-25)
  - [Autres\Web (12)](exemples/INDEX-SOURCES.md#autresweb-12)
  - [CL\CL-ILE (70)](exemples/INDEX-SOURCES.md#clcl-ile-70)
  - [CL\CL-procedural (172)](exemples/INDEX-SOURCES.md#clcl-procedural-172)
  - [COBOL (38)](exemples/INDEX-SOURCES.md#cobol-38)
  - [DDS (499)](exemples/INDEX-SOURCES.md#dds-499)
  - [Menus (16)](exemples/INDEX-SOURCES.md#menus-16)
  - [RPG\Copy (11)](exemples/INDEX-SOURCES.md#rpgcopy-11)
  - [RPG\RPG-III-400 (184)](exemples/INDEX-SOURCES.md#rpgrpg-iii-400-184)
  - [RPG\RPG-ILE (437)](exemples/INDEX-SOURCES.md#rpgrpg-ile-437)
  - [SQL (46)](exemples/INDEX-SOURCES.md#sql-46)
- [Comparaison des bibliothèques](exemples/COMPARAISON-BIBLIOTHEQUES.md) : Membres communs, différents ou identiques (généré).
- [Variantes des collaborateurs](exemples/VARIANTES.md) : Plusieurs solutions pour un même exercice (généré).
- [Contribuer avec sa bibliothèque](../contributions/README.md) : Fork, Pull Request, contribution.json.
  - [Comment contribuer (fork + Pull Request)](../contributions/README.md#comment-contribuer-fork--pull-request)
  - [`contribution.json`](../contributions/README.md#contributionjson)
  - [Ce qui est vérifié à chaque merge](../contributions/README.md#ce-qui-est-vérifié-à-chaque-merge)
  - [Règles](../contributions/README.md#règles)

## Contrôles, manques et évaluations

Ce que le wiki vérifie automatiquement et ce qui lui manque.

- [Manques des fiches](rapports/MANQUES.md) : Termes utilisés dans le code et absents des fiches (généré).
  - [Commandes CL : 69 manquants sur 115 utilises](rapports/MANQUES.md#commandes-cl--69-manquants-sur-115-utilises)
  - [Instructions / fonctions RPG (reconnues par job-i) : 45 manquants sur 113 utilises](rapports/MANQUES.md#instructions--fonctions-rpg-reconnues-par-job-i--45-manquants-sur-113-utilises)
  - [Messages (MONMSG, SQLCODE...) : 66 manquants sur 82 utilises](rapports/MANQUES.md#messages-monmsg-sqlcode--66-manquants-sur-82-utilises)
  - [Services SQL (QSYS2, SYSTOOLS) : 80 manquants sur 91 utilises](rapports/MANQUES.md#services-sql-qsys2-systools--80-manquants-sur-91-utilises)
  - [Mots-cles DDS / ecran : 87 manquants sur 105 utilises](rapports/MANQUES.md#mots-cles-dds--ecran--87-manquants-sur-105-utilises)
  - [Sources par type et bibliotheque](rapports/MANQUES.md#sources-par-type-et-bibliotheque)
- [Vérification du code contre job-i.fr](rapports/VERIFICATION-JOB-I.md) : Commandes et instructions reconnues ou à contrôler (généré).
  - [Commandes CL utilisees](rapports/VERIFICATION-JOB-I.md#commandes-cl-utilisees)
  - [Instructions / fonctions RPG reconnues](rapports/VERIFICATION-JOB-I.md#instructions--fonctions-rpg-reconnues)
- [Vérification des contributions](rapports/VERIFICATION-CONTRIBUTIONS.md) : Erreurs et avertissements par contribution (généré).
- [Évaluation des apports](rapports/EVALUATION-APPORTS.md) : Score de pertinence des documents ajoutés (généré).
- [Changements sur job-i.fr](rapports/JOBI-CHANGES.md) : Pages modifiées depuis la dernière vérification (présent seulement s'il y en a).

## Apports

Ajouter ses notes et exemples.

- [Apports personnels](apports/README.md) : Format d'un apport et évaluation automatique.
  - [Format conseillé (un fichier .md par apport)](apports/README.md#format-conseillé-un-fichier-md-par-apport)
  - [Évaluation automatique](apports/README.md#évaluation-automatique)

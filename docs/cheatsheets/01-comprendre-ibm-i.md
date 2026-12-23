# 01 - Comprendre IBM i

> Source : [job-i.fr](https://job-i.fr/) (synthèse personnelle, pages liées en fin de section). Les blocs `AUTO` sont régénérés ; **écrivez uniquement dans « Mes exemples »**.

<!-- AUTO:START -->

<!-- TOC:START -->
**Sommaire** (retour : [sommaire general](../SOMMAIRE.md))

- [AS/400 et IBM i  (source, découverte)](#as400-et-ibm-i--source-découverte)
- [Objets  (source)](#objets--source)
- [ILE  (source)](#ile--source)
- [Travaux et sous-systèmes  (source)](#travaux-et-sous-systèmes--source)
- [Profils et droits  (source)](#profils-et-droits--source)
- [Sécurité  (source)](#sécurité--source)
- [PTF  (source)](#ptf--source)
- [Performances  (source)](#performances--source)
- [Navigator for i  (source)](#navigator-for-i--source)
- [Certificat SSL/TLS  (source)](#certificat-ssltls--source)
- [Mes exemples](#mes-exemples)
<!-- TOC:END -->

## AS/400 et IBM i  ([source](https://job-i.fr/as400-vs-ibm-i), [découverte](https://job-i.fr/ibm-i))
- Même système depuis 1988 : AS/400 → iSeries (2000) → i5/OS (2004) → IBM i (2008) → 7.5 (2022) → 7.6 (2025, Power11).
- Constantes : TIMI (couche machine), stockage à un niveau, objets, base de données intégrée (Db2 for i).
- Vocabulaire : **OPM** (ancien modèle) / **ILE**, **LPAR** (partition), **PASE** (runtime AIX : Python, git), **TR/PTF** (Technology Refresh / correctifs).
- RPG entièrement libre depuis 7.2 TR3 (2015).

## Objets  ([source](https://job-i.fr/objets-ibm-i))
- Objet = nom (10 car.) + type + bibliothèque ; résolution par `*LIBL`.

| Type | Rôle |
|---|---|
| `*FILE` PF / LF / DSPF / PRTF / SAVF | table / vue-index / écran / impression / sauvegarde |
| `*PGM`, `*MODULE`, `*SRVPGM`, `*BNDDIR` | programme, module, programme de service, répertoire de liage |
| `*CMD`, `*DTAARA`, `*DTAQ` | commande, zone de données, file de données |
| `*JRN`/`*JRNRCV`, `*JOBQ`, `*OUTQ`, `*SBSD` | journal, file de travaux, file de sortie, sous-système |
| `*LIB`, `*USRPRF`, `*AUTL` | bibliothèque, profil, liste d'autorisation |

- Commandes : `WRKOBJ`, `DSPOBJD`, `CRTDUPOBJ`, `MOVOBJ`, `RNMOBJ`, `DLTOBJ`, `DSPOBJAUT`, `GRTOBJAUT`, `SAVOBJ`/`RSTOBJ`, `DSPLIBL`, `ADDLIBLE`.
- Erreurs : `CPF4101` fichier introuvable dans *LIBL, `CPF1023` doublon.

## ILE  ([source](https://job-i.fr/ile-ibm-i))
- Compilateur ILE → `*MODULE` → liage → `*PGM` ou `*SRVPGM` ; `*BNDDIR` = où le lieur cherche.
- `CRTRPGMOD`/`CRTCLMOD`/`CRTCMOD`, `CRTPGM`, `CRTSRVPGM` (source de liage EXPORT), `CRTBNDRPG` (compile + lie en une étape).
- Liage par copie (`UPDPGM`) ou par référence (`UPDSRVPGM`). `DFTACTGRP(*NO)` requis pour `ACTGRP`/`BNDDIR`.
- Ajouter les nouvelles procédures **en fin** de liste d'export (compatibilité).

## Travaux et sous-systèmes  ([source](https://job-i.fr/travaux-ibm-i))
- Job = `numéro/utilisateur/nom`. INT (QINTER, prio 20, `DSPW` au repos) ; BCH (`SBMJOB` → JOBQ → QBATCH, prio 50, `MSGW` si erreur).
- États : `RUN`, `DSPW`, `MSGW` (à traiter), `DEQW`, `DLYW`, `LCKW`.
- Commandes : `WRKACTJOB`, `WRKJOB`, `WRKSBMJOB`, `WRKUSRJOB`, `SBMJOB`, `DSPJOBLOG`, `CHGJOB`, `HLDJOB`, `RLSJOB`, `ENDJOB`.
- SQL : `QSYS2.ACTIVE_JOB_INFO`, `JOB_INFO`, `JOBLOG_INFO`.

## Profils et droits  ([source](https://job-i.fr/profils-utilisateurs-ibm-i))
- `*USRPRF` : classe (`USRCLS`), `CURLIB`, `INLMNU`, `LMTCPB`, `JOBD`, groupes (`GRPPRF`/`SUPGRPPRF`), `AUT` public (`*EXCLUDE`).
- Désactiver (`STATUS(*DISABLED)`) plutôt que supprimer ; créer demande `*SECADM`.
- `SBMJOB JOBD(*USRPRF)` : ajouter `INLLIBL(*JOBD) CURLIB(*USRPRF)`.
- Commandes : `CRTUSRPRF`, `CHGUSRPRF`, `DSPUSRPRF`, `DLTUSRPRF OWNOBJOPT(...)`, `ANZDFTPWD`, `GRTOBJAUT`. SQL : `QSYS2.USER_INFO`.

## Sécurité  ([source](https://job-i.fr/securite-ibm-i))
- `QSECURITY` : 40 recommandé (50 = très strict) ; effet au prochain IPL.
- Mots de passe : `QPWDLVL` 4, 15 car. min, 90 jours ; connexion : `QMAXSIGN` 3, `QLMTSECOFR` 1, `QINACTITV` 15 ; audit : `QAUDCTL`/`QAUDLVL`.
- Outils : `PRTSYSSECA`, `CHGSECAUD`, `ANZPRFACT`. 7.6 : MFA via `CHGSECA ADLSGNFAC`.

## PTF  ([source](https://job-i.fr/installer-ptf-ibm-i))
- Installer par groupes ; microcode côté B ; jamais `INSTYP(*DLYALL)`.
- Séquence : `CRTIMGCLG` → `VFYIMGCLG` → `INSPTF ... INSTYP(*IMMDLY)` → `PWRDWNSYS OPTION(*CNTRLD) DELAY(600) RESTART(*YES) IPLSRC(B)` → `APYPTF ... APY(*PERM)` après quelques semaines. SQL : `QSYS2.GROUP_PTF_INFO`.
- État des lieux avant commande : `QSYS2.GROUP_PTF_INFO`, `QSYS2.SOFTWARE_PRODUCT_INFO`, `SYSTOOLS.GROUP_PTF_CURRENCY` (si accès Internet). Commande Fix Central : série `DSPSYSVAL QSRLNBR`, type `WRKHDWRSC TYPE(*PRC)`.
- Avant installation : machine côté B (`DSPPTF LICPGM(5770999)`), aucune PTF en statut LOADED, `SAVSYS` avant une Technology Refresh. Images copiées dans un sous-répertoire IFS dédié (sans option UTF-8 d'ACS), puis `VFYIMGCLG TYPE(*PTF) SORT(*YES)`.
- Précautions : toujours IPL sur le côté B, lire le PSP avant de commander ; groupes HIPER et Sécurité changent plusieurs fois par mois ; numéros de groupes différents en 7.4 / 7.6 (synthèse job-i, non recoupée avec ibm.com).
- Compléments (page lue le 2026-11-20, synthèse job-i non recoupée avec ibm.com) : PTF **immédiate** ou **différée** (le microcode 5770999 est toujours différé) ; groupes cités pour 7.5 : `SF99959` (HIPER), `SF99958` (sécurité), `SF99957` (Technology Refresh), PSP `SF98750` ; unité optique virtuelle type 632B (`CRTDEVOPT RSRCNAME(*VRT)`), ne pas toucher à la 632C ; pièges : `RESTART(*NO)` avec `INSPTF` → CPF0006, application permanente trop tôt → CPF3575.

## Performances  ([source](https://job-i.fr/performances-ibm-i))
- Mesurer avant de régler : Collection Services, `ACTIVE_JOB_INFO`, `MEMORY_POOL_INFO`, `WRKSYSACT`.
- Leviers : `OVRDBF ... SEQONLY(*YES 2000)`, éviter `ACTGRP(*NEW)` sur appels fréquents, `*INLR` seulement en fin, `SAVLIB DTACPR(*MEDIUM)`.
- Valeurs : `QDYNPTYSCD`=1, `QDYNPTYADJ`=1, `QPFRADJ`=2.

## Navigator for i  ([source](https://job-i.fr/navigator-for-i))
- Interface web d'administration livrée avec IBM i (instance HTTP `*ADMIN`) : `http://<système>:2002/Navigator` (2003 en HTTPS une fois TLS configuré) ; connexion avec un profil IBM i.
- Démarrer / arrêter : `STRTCPSVR SERVER(*HTTP) HTTPSVR(*ADMIN)` / `ENDTCPSVR SERVER(*HTTP) HTTPSVR(*ADMIN)` ; arrêter `*ADMIN` coupe aussi DCM (certificats, port 2006).
- Ports : 2001 (redirection), 2002 (Navigator HTTP), 2003 (HTTPS), 2004 (ADMIN2), 2006 (DCM), 2008 (ADMIN4).
- Erreurs : NAV_300068 (nom d'hôte complet introuvable) → `ADDTCPHTE` (IP + nom complet + nom court) ; NAV_209003 (ADMIN1 sur port non sécurisé) ; NAV_201001 (nœud non chiffré, à imposer par PTF future).
- Session : délai 30 min par défaut (réglable de 5 à 720), 5 sessions simultanées par utilisateur (1 à 25) ; chaque liste a un bouton SQL (ex. `QSYS2.ACTIVE_JOB_INFO`) ; pas de rubrique Base de données (SQL → ACS ou Code for IBM i). Rester en HTTP sur réseau ouvert expose profil et mot de passe.
- TLS / certificats (page du 2026-12-04) : CA locale valide 3 650 jours (DCM : 2 à 7 300), certificat serveur 1 an à renouveler ; protocoles TLS 1.2 et 1.3 retenus ; relance d'ADMIN1 par `STRTCPSVR SERVER(*IAS) INSTANCE(ADMIN1)` (≈ 40 s avant réponse du port 2003) ; après installation de PTF, `STRSBS QHTTPSVR` si le sous-système a été arrêté.
- Fonctions (page du 2026-12-06) : tableau de bord (UC, ASP système, licence), travaux / sous-systèmes / OUTQ (équivalents WRKACTJOB, DSPJOBLOG, WRKSBS, WRKOUTQ), spools en PDF, QSYSOPR, valeurs système, groupes de PTF, serveurs TCP/IP, IFS, profils, journal d'audit, historique UC (Collection Services). Prérequis : nom complet résolu (DNS ou table d'hôtes), sinon NAV_300068.
- Non vérifié ailleurs : page job-i seule consultée (relevés chiffrés sur une machine de formation 7.5 TR8).
## Certificat SSL/TLS  ([source](https://job-i.fr/certificat-ssl-ibm-i))
- Sans certificat, le 5250 envoie le mot de passe en clair. Outil : DCM (`http://<système>:2006/dcm`, `https://…:2007/dcm` une fois TLS actif), magasin `*SYSTEM` ; droits spéciaux `*ALLOBJ` + `*SECADM` ; produits 5770-SS1 option 34, 5770-DG1, 5770-JV1 option 17 ; instance `*ADMIN` démarrée (`STRTCPSVR SERVER(*HTTP) HTTPSVR(*ADMIN)`). Sur le port 2006 les mots de passe passent en clair : tunnel SSH en attendant le 2007.
- Autorité : locale (gratuite, racine à installer sur chaque poste) ou externe (CSR créée dans DCM, signée ailleurs ; importer racine, intermédiaire, puis certificat « Server or Client » ; fichiers déposés par Upload Certificate, CCSID 850). Noms alternatifs : nom complet (DCM refuse un nom sans point) et IP si besoin.
- Affecter (Assign) le certificat à Telnet (`QIBM_QTV_TELNET_SERVER`, port 992) **et** aux serveurs hôtes (central 9470, connexion 9476, etc. 9471-9475) : Telnet seul ne suffit pas pour ACS (erreur MSGGEN004). Vue SQL : `QSYS2.CERTIFICATE_USAGE_INFO` (7.5). Instance HTTP : définition `QIBM_HTTP_SERVER_<INSTANCE>`, `SSLEngine On`, `SSLAppName`, redémarrage `STRTCPSVR SERVER(*HTTP) RESTART(*HTTP) HTTPSVR(<instance>)` ; Telnet et serveurs hôtes présentent le nouveau certificat dès l'affectation (constaté), IBM conseille pourtant de les redémarrer (`ENDTCPSVR`/`STRTCPSVR`, `ENDHOSTSVR`/`STRHOSTSVR`).
- Contrôle : `openssl s_client -connect <hôte>:992 -CAfile ca.crt -verify_hostname <hôte>` ; code 0 = ok, 19 = autorité inconnue du poste, 62/64 = nom ou IP absents du certificat. Poste : empreinte vérifiée par un autre canal, puis `certutil -user -addstore Root ca.crt` (Windows), `update-ca-certificates` (Debian/Ubuntu) ; ACS : Outils > Gestion des clés (liste de confiance propre) ; connexion SSL cochée, port 992.
- Renouvellement : DCM colore en jaune sous 90 jours ; `QSYS2.CERTIFICATE_INFO` (mot de passe `*NOPWD`) pour lister les échéances ; renouveler l'autorité locale oblige à recréer le certificat serveur et à réinstaller la racine partout. Un certificat expiré empêche le démarrage d'une instance HTTP en TLS (HTP8351, selon IBM).
- Messages cités par la page : MSGGEN004, MSGSSL002 (ACS), ZUI_54036 / ZUI_13321 (assistant TLS), HTP8351 / HTP8083, CRYPT_E_NO_REVOCATION_CHECK (curl : `--ssl-no-revoke`).
- Non vérifié ailleurs : page job-i seule consultée (relevés sur machines de formation 7.5, décembre 2026) ; les passages « selon IBM » n'ont pas été recoupés sur ibm.com ; `QSYS2.CERTIFICATE_USAGE_INFO` / `CERTIFICATE_INFO` absents de la fiche 04.
<!-- AUTO:END -->

## Mes exemples
_Exemples tirés de mon travail (compléter via `docs/apports/`)._

- **Sauvegarde d'une bibliothèque en SAVF** : [SAVECL](../../sources/CL/CL-procedural/BIB05/SAVECL.md) — `CRTSAVF` + `MONMSG CPF7302` + `SAVOBJ DEV(*SAVF)`.
- **Environnement automatisé** (JOBQ, OUTQ, JOBD, SBS, CLS) : [ENVAUTO](../../sources/CL/CL-procedural/BIB05/ENVAUTO.md).
- **Export de sources vers l'IFS** : [EXPSRCIFS](../../sources/CL/CL-procedural/BIB05/EXPSRCIFS.md).

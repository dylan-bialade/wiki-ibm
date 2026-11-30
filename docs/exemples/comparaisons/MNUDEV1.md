# MNUDEV1 : 2 versions differentes dans 2 bibliotheques

Meme nom de membre, code different : facons de faire ou de penser differentes. Similarite = part de lignes (normalisees) en commun avec la premiere version. Retour : [index des comparaisons](../COMPARAISON-BIBLIOTHEQUES.md).

| Bibliotheque | Fichier source | Type | Lignes | Similarite | Techniques | Source |
|---|---|---|---|---|---|---|
| BIB06 | QMNUSRC | Menus | 114 | 100 % | DDS (R/K/PFILE) | [MNUDEV1.md](../../../sources/Menus/BIB06/MNUDEV1.md) |
| BIB10 | QMNUSRC | Menus | 114 | 91 % | DDS (R/K/PFILE) | [MNUDEV1.md](../../../sources/Menus/BIB10/MNUDEV1.md) |

## Differences

- Techniques communes : DDS (R/K/PFILE)

## Codes

### BIB06 (Menus, 114 lignes)

```text
     A* Menu de format libre : MNUDEV1
     A*%%TS  SD  20261002  111457  XUAN        REL-V7R5M0  5770-WDS
     A*%%EC
     A                                      DSPSIZ(24 80 *DS3                  -
     A                                             27 132 *DS4)
     A                                      CHGINPDFT
     A                                      INDARA
     A                                      PRINT(*LIBL/QSYSPRT)
     A          R MNUDEV1
     A*%%TS  SD  20261002  110329  XUAN        REL-V7R5M0  5770-WDS
     A                                      DSPMOD(*DS3)
     A                                      LOCK
     A                                      SLNO(01)
     A                                      CLRL(*ALL)
     A                                      ALWROL
     A                                      CF03
     A                                      HELP
     A                                      HOME
     A                                      HLPRTN
     A                                  6  3'Choisir une des options suivantes -
     A                                      :'
     A                                      COLOR(BLU)
     A                                  7  7'1.'
     A* CMDPROMPT  Ne pas supprimer cette spécification DDS.
     A                                019  2'Option ou commande                -
     A                                          '
     A                                  1 18' ____  ____  _  _    _  _  ____  _-
     A                                      _ _  _  _ '
     A                                      COLOR(RED)
     A                                  2 18'(    \(  __)/ )( \  ( \/ )(  __)( -
     A                                       ( \/ )( \ '
     A                                      COLOR(RED)
     A                                  3 19') D ( ) _) \ \/ /  / \/ \ ) _) /  -
     A                                        /) \/ ( '
     A                                      COLOR(RED)
     A                                  4 18'(____/(____) \__/   \_)(_/(____)\_-
     A                                      )__)\____/ '
     A                                      DSPATR(UL)
     A                                      COLOR(RED)
     A                                  7 10'Lancer PDM'
     A                                  8 10'11.'
     A                                  9  7'2.'
     A                                  9 10'Lancer SDA'
     A                                 10  7'3.'
     A                                 10 10'Envoyer un message'
     A                                 11  7'4.'
     A                                 11 10'Gerer les messages'
     A                                 13  7'6.'
     A                                 15  7'8.'
     A                                 16  7'9.'
     A                                 13 10'Gestion des travaux Utilisateurs'
     A                                 15 10'Afficher mes spools'
     A                                 16 10'Supprimer mes spools'
     A                                  1 72DATE
     A                                      EDTCDE(Y)
     A                                  2 72TIME
     A                                  1  7SYSNAME
     A                                  2  7USER
     A                                  6 62'/`.'
     A                                  7 60'o_/'
     A                                      COLOR(BLU)
     A                                  8 61'\/\'
     A                                      COLOR(BLU)
     A                                  9 61'|    \'
     A                                 10 60'/      `\'
     A                                  7 64'\'
     A                                  8 65'`.'
     A                                 18  6'90.'
     A                                 18 10'Fin de session'
     A                                  8 14'Gestion des membres'
     A                                      COLOR(GRN)
     A                                 11 59'._________.'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 12 59'|._______.|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 13 59'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 13 62'WRK#'
     A                                 13 68'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 14 59'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 14 68'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 15 59'|"_______"|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 16 57'._^_________^_.'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 17 57'| ___~   IBM i|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 18 57'"============="'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                  2  3'USR'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  1  3'SYS'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  1 67'DATE'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  2 67'TIME'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
```

### BIB10 (Menus, 114 lignes)

```text
     A* Menu de format libre : MNUDEV1
     A*%%TS  SD  20261116  094452  XUAN        REL-V7R5M0  5770-WDS
     A*%%EC
     A                                      DSPSIZ(24 80 *DS3                  -
     A                                             27 132 *DS4)
     A                                      CHGINPDFT
     A                                      INDARA
     A                                      PRINT(*LIBL/QSYSPRT)
     A          R MNUDEV1
     A*%%TS  SD  20261102  105321  XUAN        REL-V7R5M0  5770-WDS
     A                                      DSPMOD(*DS3)
     A                                      LOCK
     A                                      SLNO(01)
     A                                      CLRL(*ALL)
     A                                      ALWROL
     A                                      CF03
     A                                      HELP
     A                                      HOME
     A                                      HLPRTN
     A                                  6  3'Choisir une des options suivantes -
     A                                      :'
     A                                      COLOR(BLU)
     A                                  7  7'1.'
     A* CMDPROMPT  Ne pas supprimer cette spécification DDS.
     A                                019  2'Option ou commande                -
     A                                          '
     A                                  1 18' ____  ____  _  _    _  _  ____  _-
     A                                      _ _  _  _ '
     A                                      COLOR(RED)
     A                                  2 18'(    \(  __)/ )( \  ( \/ )(  __)( -
     A                                       ( \/ )( \ '
     A                                      COLOR(RED)
     A                                  3 19') D ( ) _) \ \/ /  / \/ \ ) _) / ,-
     A                                      '' /) \/ ( '
     A                                      COLOR(RED)
     A                                  4 18'(____/(____) \__/   \_)(_/(____)\_-
     A                                      )__)\____/ '
     A                                      DSPATR(UL)
     A                                      COLOR(RED)
     A                                  7 10'Lancer PDM'
     A                                  8 10'11.'
     A                                  9  7'2.'
     A                                  9 10'Lancer SDA'
     A                                 10  7'3.'
     A                                 10 10'Envoyer un message'
     A                                 11  7'4.'
     A                                 11 10'Gerer les messages'
     A                                 13  7'6.'
     A                                 15  7'8.'
     A                                 16  7'9.'
     A                                 13 10'Gestion des travaux Utilisateurs'
     A                                 15 10'Afficher mes spools'
     A                                 16 10'Supprimer mes spools'
     A                                  1 72DATE
     A                                      EDTCDE(Y)
     A                                  2 72TIME
     A                                  1  7SYSNAME
     A                                  2  7USER
     A                                  6 62'/`.'
     A                                  7 60'o_/'
     A                                      COLOR(BLU)
     A                                  8 61'\/\'
     A                                      COLOR(BLU)
     A                                  9 61'|    \'
     A                                 10 60'/      `\'
     A                                  7 64'\'
     A                                  8 65'`.'
     A                                 18  6'90.'
     A                                 18 10'Fin de session'
     A                                  8 14'Gestion des membres'
     A                                      COLOR(GRN)
     A                                 11 59'._________.'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 12 59'|._______.|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 13 59'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 13 62'WRK#'
     A                                 13 68'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 14 59'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 14 68'||'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 15 59'|"_______"|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 16 57'._^_________^_.'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 17 57'| ___~   IBM i|'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                 18 57'"============="'
     A                                      DSPATR(RI)
     A                                      COLOR(WHT)
     A                                  2  3'USR'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  1  3'SYS'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  1 67'DATE'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
     A                                  2 67'TIME'
     A                                      COLOR(BLU)
     A                                      DSPATR(UL)
```

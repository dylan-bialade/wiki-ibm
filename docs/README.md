# Documentation : où trouver quoi

Navigation détaillée par sujet : [sommaire général](SOMMAIRE.md).

| Dossier | Contenu | Modification |
|---|---|---|
| [formation/](formation/README.md) | Cours, en 14 parties | à la main |
| [cheatsheets/](cheatsheets/README.md) | Fiches mémo | à la main (blocs automatiques exceptés) |
| [guides/](guides/CYCLE-RPG.md) | Guides par sujet (cycle RPG, impression, SQL avancé, ILE et services web) et exemples du cycle | à la main |
| [enonces/](enonces/README.md) | Résumés anonymisés des énoncés | à la main |
| [apports/](apports/README.md) | Notes à évaluer avant intégration | à la main ou par script |
| [exemples/](exemples/INDEX-SOURCES.md) | Index des sources, comparaisons et variantes | généré par les scripts |
| [rapports/](rapports/MANQUES.md) | Manques, vérifications, évaluations | généré par les scripts |
| [assistant/](assistant/PROMPT-SYSTEME.md) | Réglages et tests de l'assistant | à la main |

## Liens stables pour les outils extérieurs

Un outil extérieur au wiki ne doit pas écrire le chemin d'une page : il utilise un identifiant de
[`liens.json`](../liens.json) (exemple : `formation-rpg3`), qui donne l'emplacement actuel.

* **Déplacer une page** : lancer `scripts/Verify-Liens.ps1 -Corriger`, puis versionner `liens.json`.
* **Renommer une page ou un titre visé par une ancre** : corriger `page` ou `ancre` à la main.
* **Ne jamais renommer ni supprimer un identifiant** : les outils en dépendent. On peut en ajouter.
* Le contrôle GitHub « Verifier les liens stables » échoue si un identifiant pointe dans le vide.
  Il ne détecte pas la suppression d'un identifiant.

## Où ranger une nouvelle page

* Un cours de la formation va dans `formation/`, une syntaxe courte dans `cheatsheets/`.
* Un sujet approfondi qui n'entre dans aucun des deux va dans `guides/`.
* Chercher d'abord si une page traite déjà le sujet. Une nouvelle page s'ajoute à `scripts/sommaire.json`.

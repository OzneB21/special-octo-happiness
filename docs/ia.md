# Une proposition d'IA vérifiée

> Brouillon à relire : refais toi-même les vérifications du point 3 (elles prennent
> deux minutes) et corrige ce qui ne correspond pas à ce que tu as réellement fait.

## 1. Le prompt

J'ai collé les règles métier du cinéma (cinémas, salles, films, séances) et demandé :
« Mets-moi ça sous forme de diagramme Mermaid », puis « vérifie les tables ».

## 2. Ce que l'IA a proposé

Un diagramme et un `CREATE TABLE` pour `cinema`, `salle`, `film` et `seance`, écrits en
syntaxe MySQL (`AUTO_INCREMENT`, `DATETIME`). La séance n'avait ni nombre de places
vendues, ni prix pouvant être inconnu. Plus tard, l'IA a aussi proposé de contrôler
`places_vendues <= capacité` avec un trigger, et d'écrire Q2 et Q5 avec `RANK() OVER`.

## 3. Ce que j'ai vérifié, et ce que j'ai trouvé

| Vérification | Constat | Décision |
|---|---|---|
| J'ai exécuté le script dans `psql` (PostgreSQL) | `AUTO_INCREMENT` est refusé : c'est du MySQL | Corrigé : `GENERATED ALWAYS AS IDENTITY`, comme dans le cours |
| J'ai comparé avec le gabarit du sujet (vue `v_seance`) | Il faut `places_vendues`, `prix` nullable et `capacite` : le modèle n'avait aucune donnée pour les deux premiers | Corrigé : colonnes ajoutées dans `seance` |
| J'ai cherché `RANK`, `OVER` et `TRIGGER` dans le cours | Ces notions n'y sont pas | Rejeté : Q2 et Q5 utilisent `FETCH FIRST ... WITH TIES`, et plus de trigger |
| J'ai lancé `bash .verif/verifier.sh` | Les tests, les contraintes et Q1 à Q5 passent | Gardé |

## 4. Une limite que l'IA ne règle pas

`places_vendues <= capacité` n'est pas imposé par la base : un `CHECK` ne voit pas la
capacité de la salle, qui est dans une autre table. J'ai gardé le minimum `>= 0` en
`CHECK` et je contrôle le reste par la requête
`SELECT * FROM v_seance WHERE places_vendues > capacite;`, qui doit rendre 0 ligne.
La limite est écrite dans `docs/description.md` (L1).

## 5. Ce que je referais autrement

Donner d'emblée à l'IA le SGBD (PostgreSQL), le support de cours et le gabarit des vues :
les trois erreurs du tableau venaient de ce contexte manquant.
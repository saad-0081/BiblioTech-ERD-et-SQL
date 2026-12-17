# BiblioTech – Base de données de la médiathèque

Base de données relationnelle **PostgreSQL** pour gérer les adhérents, les ouvrages, les
catégories et les prêts d'une médiathèque. Elle servira de socle à l'application web.

- **Bibliothécaires** : enregistrer les prêts et les retours, chercher un ouvrage ou un adhérent.
- **Responsable** : suivre l'activité, les retards et les ouvrages les plus demandés.

## Schéma ERD

![ERD de la médiathèque](ERD_-_Médiathèque_drawio.png)

| Relation | Cardinalité | Explication |
|---|---|---|
| adherent – pret | 1:N | Un adhérent fait plusieurs prêts ; un prêt concerne un seul adhérent. |
| ouvrage – pret | 1:N | Un ouvrage est emprunté plusieurs fois ; un prêt concerne un seul ouvrage. |
| ouvrage – categorie | N:N | Résolue par la table pivot `ouvrage_categorie` (clé primaire composée). |

## Contenu du dépôt

| Fichier | Rôle |
|---|---|
| `ERD_-_Médiathèque_drawio.png` | Schéma ERD |
| `00_create_database.sql` | Création de la base `mediatheque` (inutile avec Docker, voir plus bas) |
| `schema.sql` | Tables, clés et contraintes (réexécutable) |
| `data.sql` | Jeu de test : 12 adhérents, 20 ouvrages, 6 catégories, 20 prêts |
| `queries.sql` | 16 requêtes documentées (Q01 à Q16) |
| `tests.sql` | 25 tests d'intégrité (chaque test est annulé par `ROLLBACK`) |
| `tests-manuels.md` | Journal des tests, messages d'erreur et captures |
| `screenshots/` | Captures des tests |

## Règles d'intégrité

- **UNIQUE** : email de l'adhérent, ISBN de l'ouvrage, libellé de la catégorie.
- **NOT NULL** sur les champs obligatoires.
- **DEFAULT** : statut `actif`, date d'inscription et date de sortie = date du jour, 1 exemplaire.
- **CHECK** (nommés) : statut `actif` ou `suspendu`, exemplaires ≥ 0, année entre 1000 et 2100,
  retour prévu et retour réel postérieurs à la sortie.
- **RESTRICT** : impossible de supprimer un adhérent ou un ouvrage qui a des prêts.
- **CASCADE** : supprimer un ouvrage ou une catégorie supprime ses lignes dans le pivot.

## Recréer la base avec Docker

Prérequis : **Docker Desktop lancé** (« Engine running »).

### 1. Lancer PostgreSQL

La base `mediatheque` est créée automatiquement grâce à `POSTGRES_DB`.

```powershell
docker run --name postgres-db `
  -e POSTGRES_PASSWORD=postgres `
  -e POSTGRES_DB=mediatheque `
  -p 127.0.0.1:5433:5432 -d postgres:18
```

Sous Linux, macOS ou Git Bash, remplacer les `` ` `` de fin de ligne par des `\`.
Le conteneur est ensuite relancé avec `docker start postgres-db`.

### 2. Se placer dans le dossier du projet

```powershell
cd C:\chemin\vers\BiblioTech-ERD-et-SQL
```

### 3. Créer les tables et charger les données

**PowerShell (Windows) :**

```powershell
Get-Content schema.sql -Raw -Encoding UTF8 | docker exec -i postgres-db psql -U postgres -d mediatheque
Get-Content data.sql   -Raw -Encoding UTF8 | docker exec -i postgres-db psql -U postgres -d mediatheque
```

**Linux, macOS, Git Bash, CMD :**

```bash
docker exec -i postgres-db psql -U postgres -d mediatheque < schema.sql
docker exec -i postgres-db psql -U postgres -d mediatheque < data.sql
```

Les deux scripts sont réexécutables : `schema.sql` supprime puis recrée les tables,
`data.sql` vide les tables et remet les identifiants à 1.

### 4. Vérifier

```powershell
docker exec -it postgres-db psql -U postgres -d mediatheque -c "\dt"
docker exec -it postgres-db psql -U postgres -d mediatheque -c "SELECT COUNT(*) FROM pret;"
```

Résultat attendu : 5 tables et 20 prêts.

### 5. Rejouer les requêtes et les tests

```powershell
Get-Content queries.sql -Raw -Encoding UTF8 | docker exec -i postgres-db psql -U postgres -d mediatheque
Get-Content tests.sql   -Raw -Encoding UTF8 | docker exec -i postgres-db psql -U postgres -d mediatheque
```

Session interactive (taper `\q` pour quitter) :

```powershell
docker exec -it postgres-db psql -U postgres -d mediatheque
```

Dans `psql` : `\dt` liste les tables, `\d pret` affiche la structure et les contraintes.

## Recréer la base sans Docker

Avec PostgreSQL installé en local :

```bash
psql -U postgres -f 00_create_database.sql
psql -U postgres -d mediatheque -f schema.sql -f data.sql
```

## Jeu de test

Il couvre les cas demandés : retours à l'heure, retours tardifs, prêts en cours et en retard,
ouvrage emprunté plusieurs fois, ouvrages jamais empruntés (ids 16 à 20), adhérents sans prêt
(ids 11 et 12), adhérents suspendus (ids 4 et 12). Les ISBN sont fictifs mais respectent le
format ISBN-13. Les requêtes de retard utilisent `CURRENT_DATE` : leur résultat dépend du jour
d'exécution (le jeu de test a été construit autour du 17/12/2026).

## Requêtes (`queries.sql`)

| N° | Besoin |
|---|---|
| Q01–Q04 | Adhérents actifs, catalogue trié, recherche d'un ouvrage, recherche d'un adhérent |
| Q05–Q06 | Prêts en cours, prêts en retard avec coordonnées de l'adhérent (`INNER JOIN`) |
| Q07–Q08 | Prêts par adhérent y compris 0 (`LEFT JOIN`), adhérents à 2 prêts ou plus (`HAVING`) |
| Q09–Q10 | Ouvrages les plus demandés, ouvrages jamais empruntés |
| Q11–Q12 | Ouvrages avec catégories (pivot), exemplaires par catégorie (`SUM`, `AVG`) |
| Q13–Q16 | Retours tardifs, durée moyenne d'un prêt, exemplaires disponibles, prêts par catégorie |

## Tests d'intégrité

Les 25 tests sont dans `tests.sql` ; le détail (messages d'erreur, captures) est dans
`tests-manuels.md`. Exemple, email en double :

```sql
BEGIN;
INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Doublon', 'yassine.alaoui@example.com');
ROLLBACK;
-- ERROR:  duplicate key value violates unique constraint "uq_adherent_email"
```

## Dépannage

| Problème | Solution |
|---|---|
| `failed to connect to the docker API` | Lancer Docker Desktop et attendre « Engine running ». |
| `container ... is not running` | `docker start postgres-db` |
| `container name already in use` | `docker rm -f postgres-db`, puis refaire l'étape 1. |
| `port is already allocated` | Changer le port : `-p 127.0.0.1:5434:5432`. |
| `database "mediatheque" does not exist` | `docker exec -it postgres-db psql -U postgres -c "CREATE DATABASE mediatheque;"` |
| Accents mal affichés dans PowerShell | Garder `-Encoding UTF8` dans `Get-Content`. |
| Repartir de zéro | `docker rm -f postgres-db`, puis étapes 1 à 3. |

## Technologies

PostgreSQL 18 (Docker), SQL, draw.io (ERD), Git et GitHub.
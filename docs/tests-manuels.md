# Journal de tests manuels

## 1. Informations du projet

- Projet : BiblioTech
- Base de données : mediatheque
- SGBD : PostgreSQL 16
- Environnement : Docker (`postgres:16`)
- Script : `tests.sql` (chaque test est dans une transaction annulée par `ROLLBACK`)
- Commande : `docker exec -i mediatheque-db psql -U postgres -d mediatheque < tests.sql`

## 2. Liste des tests

| ID | Test | Résultat attendu | Statut |
|---|---|---|---|
| T01 | Email en double | Refusé (`uq_adherent_email`) | Réussi |
| T02 | ISBN en double | Refusé (`uq_ouvrage_isbn`) | Réussi |
| T03 | Supprimer un adhérent avec prêts | Refusé (`RESTRICT`) | Réussi |
| T04 | Valeurs DEFAULT (adhérent) | statut = actif, date du jour | Réussi |
| T05 | CHECK statut invalide | Refusé (`chk_adherent_statut`) | Réussi |
| T06 | CHECK exemplaires négatifs | Refusé (`chk_ouvrage_exemplaires`) | Réussi |
| T07 | CHECK retour prévu avant sortie | Refusé (`chk_pret_retour_prevue`) | Réussi |
| T08 | CHECK retour réel avant sortie | Refusé (`chk_pret_retour_reelle`) | Réussi |
| T09 | Supprimer un ouvrage emprunté | Refusé (`RESTRICT`) | Réussi |
| T10 | Supprimer un ouvrage jamais emprunté | Accepté, lignes du pivot supprimées (`CASCADE`) | Réussi |
| T11 | Valeur DEFAULT (nb_exemplaires) | 1 | Réussi |
| T12 | Prêt pour un adhérent inexistant | Refusé (clé étrangère) | Réussi |
| T13 | NOT NULL : adhérent sans nom | Refusé | Réussi |
| T14 | NOT NULL : ouvrage sans ISBN | Refusé | Réussi |
| T15 | NOT NULL : prêt sans retour prévu | Refusé | Réussi |
| T16 | Prêt pour un ouvrage inexistant | Refusé (`fk_pret_ouvrage`) | Réussi |
| T17 | Pivot avec catégorie inexistante | Refusé (`fk_oc_categorie`) | Réussi |
| T18 | Pivot : couple en double | Refusé (clé primaire composée) | Réussi |
| T19 | Catégorie avec libellé en double | Refusé (`uq_categorie_libelle`) | Réussi |
| T20 | CHECK année 5000 | Refusé (`chk_ouvrage_annee`) | Réussi |
| T21 | Supprimer une catégorie | Pivot nettoyé, ouvrages conservés | Réussi |
| T22 | DEFAULT `date_sortie` | Date du jour | Réussi |
| T23 | Prêt en cours (retour réel NULL) | Accepté | Réussi |
| T24 | Suspendre un adhérent | statut = suspendu | Réussi |
| T25 | Enregistrer un retour | `date_retour_reelle` = date du jour | Réussi |

## 3. Détails des tests

### T01 – Email en double
- Action : insérer un adhérent avec l'email `yassine.alaoui@example.com` (déjà présent).
- Résultat obtenu : insertion refusée.

```
ERROR:  duplicate key value violates unique constraint "uq_adherent_email"
DETAIL:  Key (email)=(yassine.alaoui@example.com) already exists.
```

### T02 – ISBN en double
- Action : insérer un ouvrage avec l'ISBN du Petit Prince.

```
ERROR:  duplicate key value violates unique constraint "uq_ouvrage_isbn"
DETAIL:  Key (isbn)=(978-2-07-000001-2) already exists.
```

### T03 – Suppression d'un adhérent avec prêts (RESTRICT)
- Action : `DELETE FROM adherent WHERE id_adherent = 1;`

```
ERROR:  update or delete on table "adherent" violates foreign key constraint "fk_pret_adherent" on table "pret"
DETAIL:  Key (id_adherent)=(1) is still referenced from table "pret".
```

### T04 – Valeurs DEFAULT
- Action : ajouter un adhérent sans statut ni date.
- Résultat obtenu : `statut = actif`, `date_inscription` = date du jour.

### T05 – CHECK sur le statut
- Action : insérer un adhérent avec `statut = 'inactif'`.

```
ERROR:  new row for relation "adherent" violates check constraint "chk_adherent_statut"
```

### T06 – CHECK sur le nombre d'exemplaires
- Action : insérer un ouvrage avec `nb_exemplaires = -1`.

```
ERROR:  new row for relation "ouvrage" violates check constraint "chk_ouvrage_exemplaires"
```

### T07 – Retour prévu avant la sortie
- Action : sortie le 16/12/2026, retour prévu le 10/12/2026.

```
ERROR:  new row for relation "pret" violates check constraint "chk_pret_retour_prevue"
```

### T08 – Retour réel avant la sortie
- Action : sortie le 16/12/2026, retour réel le 10/12/2026.

```
ERROR:  new row for relation "pret" violates check constraint "chk_pret_retour_reelle"
```

### T09 – Suppression d'un ouvrage emprunté (RESTRICT)
- Action : `DELETE FROM ouvrage WHERE id_ouvrage = 1;`

```
ERROR:  update or delete on table "ouvrage" violates foreign key constraint "fk_pret_ouvrage" on table "pret"
DETAIL:  Key (id_ouvrage)=(1) is still referenced from table "pret".
```

### T10 – Suppression d'un ouvrage jamais emprunté (CASCADE)
- Action : supprimer l'ouvrage 16 (`1984`, jamais emprunté).
- Résultat obtenu : `DELETE 1`, lignes du pivot pour cet ouvrage : 2 avant, 0 après.

### T11 – DEFAULT sur nb_exemplaires
- Action : insérer un ouvrage sans `nb_exemplaires`.
- Résultat obtenu : `nb_exemplaires = 1`.

### T12 – Clé étrangère
- Action : créer un prêt pour l'adhérent 9999.

```
ERROR:  insert or update on table "pret" violates foreign key constraint "fk_pret_adherent"
DETAIL:  Key (id_adherent)=(9999) is not present in table "adherent".
```

### T13 – NOT NULL : adhérent sans nom
```
ERROR:  null value in column "nom" of relation "adherent" violates not-null constraint
```

### T14 – NOT NULL : ouvrage sans ISBN
```
ERROR:  null value in column "isbn" of relation "ouvrage" violates not-null constraint
```

### T15 – NOT NULL : prêt sans date de retour prévue
```
ERROR:  null value in column "date_retour_prevue" of relation "pret" violates not-null constraint
```

### T16 – Prêt pour un ouvrage inexistant
```
ERROR:  insert or update on table "pret" violates foreign key constraint "fk_pret_ouvrage"
DETAIL:  Key (id_ouvrage)=(9999) is not present in table "ouvrage".
```

### T17 – Pivot avec une catégorie inexistante
```
ERROR:  insert or update on table "ouvrage_categorie" violates foreign key constraint "fk_oc_categorie"
DETAIL:  Key (id_categorie)=(9999) is not present in table "categorie".
```

### T18 – Pivot : couple en double
```
ERROR:  duplicate key value violates unique constraint "ouvrage_categorie_pkey"
DETAIL:  Key (id_ouvrage, id_categorie)=(1, 1) already exists.
```

### T19 – Catégorie avec libellé en double
```
ERROR:  duplicate key value violates unique constraint "uq_categorie_libelle"
DETAIL:  Key (libelle)=(Roman) already exists.
```

### T20 – CHECK sur l'année de publication
```
ERROR:  new row for relation "ouvrage" violates check constraint "chk_ouvrage_annee"
```

### T21 – Suppression d'une catégorie (CASCADE sur le pivot)
- Action : supprimer la catégorie 6 (Science-fiction).
- Résultat obtenu : lignes du pivot 1 avant, 0 après ; l'ouvrage 16 (`1984`) existe toujours.

### T22 – DEFAULT sur date_sortie
- Action : créer un prêt sans `date_sortie`.
- Résultat obtenu : `date_sortie` = date du jour.

### T23 – Prêt en cours
- Action : créer un prêt sans `date_retour_reelle`.
- Résultat obtenu : accepté, `date_retour_reelle` vide (NULL).

### T24 – Suspendre un adhérent
- Action : `UPDATE adherent SET statut = 'suspendu' WHERE id_adherent = 2;`
- Résultat obtenu : `UPDATE 1`, statut = `suspendu`.

### T25 – Enregistrer un retour
- Action : `UPDATE pret SET date_retour_reelle = CURRENT_DATE WHERE id_pret = 4;`
- Résultat obtenu : `UPDATE 1`, `date_retour_reelle` = date du jour.

## 4. Captures d'écran

À ajouter dans `screenshots/` après exécution dans ton terminal :

![T01 email en double](screenshots/test-insertion-invalide.png)
![T04 valeurs DEFAULT](screenshots/test-default.png)
![T03 suppression RESTRICT](screenshots/test-restrict.png)
![T05 contrainte CHECK](screenshots/test-check.png)

## 5. Conclusion

Les 25 tests passent : unicité, valeurs par défaut, contraintes `CHECK`, clés étrangères,
`NOT NULL`, `RESTRICT` et `CASCADE` se comportent comme prévu, avec des messages d'erreur explicites.
-- Test 1 : Vérifier les emails uniques.
SELECT email, COUNT(*)
FROM adherent
GROUP BY email
HAVING COUNT(*) > 1;


-- Test 2 : Vérifier les ISBN uniques.
SELECT isbn, COUNT(*)
FROM ouvrage
GROUP BY isbn
HAVING COUNT(*) > 1;


-- Test 3 : Supprimer un adhérent qui a un prêt.
-- PostgreSQL doit refuser la suppression.
BEGIN;

DELETE FROM adherent
WHERE id_adherent = 1;

ROLLBACK;


-- Test 4 : Vérifier le statut par défaut.
-- Le statut doit être actif.
BEGIN;

INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Ahmed', 'test@example.com')
RETURNING *;

ROLLBACK;


-- Test 5 : Vérifier le nombre d'exemplaires par défaut.
-- Le nombre doit être 1.
BEGIN;

INSERT INTO ouvrage (titre, auteur, isbn)
VALUES ('Livre test', 'Auteur test', 'TEST-001')
RETURNING *;

ROLLBACK;


-- Test 6 : Tester une date de retour prévue incorrecte.
-- PostgreSQL doit refuser cette date.
BEGIN;

INSERT INTO pret (
    date_sortie,
    date_retour_prevue,
    id_adherent,
    id_ouvrage
)
VALUES ('2026-12-16', '2026-12-10', 1, 1);

ROLLBACK;


-- Test 7 : Tester une date de retour réelle incorrecte.
-- PostgreSQL doit refuser cette date.
BEGIN;

INSERT INTO pret (
    date_sortie,
    date_retour_prevue,
    date_retour_reelle,
    id_adherent,
    id_ouvrage
)
VALUES ('2026-12-16', '2026-12-25', '2026-12-10', 1, 1);

ROLLBACK;


-- Test 8 : Ajouter deux adhérents avec le même email.
-- PostgreSQL doit refuser le deuxième email.
BEGIN;

INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Ahmed', 'test@example.com');

INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Ali', 'test@example.com');

-- Erreur obtenue :
-- duplicate key value violates unique constraint
-- "adherent_email_key"

ROLLBACK;
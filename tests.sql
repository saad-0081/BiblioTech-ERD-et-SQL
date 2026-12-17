
BEGIN;
INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Doublon', 'yassine.alaoui@example.com');
ROLLBACK;

BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn)
VALUES ('Copie', 'Auteur', (SELECT isbn FROM ouvrage WHERE id_ouvrage = 1));
ROLLBACK;

BEGIN;
DELETE FROM adherent WHERE id_adherent = 1;
ROLLBACK;

BEGIN;
INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Defaut', 'defaut@example.com')
RETURNING id_adherent, statut, date_inscription;
ROLLBACK;

BEGIN;
INSERT INTO adherent (nom, prenom, email, statut)
VALUES ('Test', 'Statut', 'statut@example.com', 'inactif');
ROLLBACK;

BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn, nb_exemplaires)
VALUES ('Negatif', 'Auteur', '978-2-07-999999-0', -1);
ROLLBACK;

BEGIN;
INSERT INTO pret (date_sortie, date_retour_prevue, id_adherent, id_ouvrage)
VALUES ('2026-12-16', '2026-12-10', 1, 1);
ROLLBACK;

BEGIN;
INSERT INTO pret (date_sortie, date_retour_prevue, date_retour_reelle, id_adherent, id_ouvrage)
VALUES ('2026-12-16', '2026-12-25', '2026-12-10', 1, 1);
ROLLBACK;

BEGIN;
DELETE FROM ouvrage WHERE id_ouvrage = 1;
ROLLBACK;

BEGIN;
SELECT COUNT(*) AS lignes_pivot_avant FROM ouvrage_categorie WHERE id_ouvrage = 16;
DELETE FROM ouvrage WHERE id_ouvrage = 16;
SELECT COUNT(*) AS lignes_pivot_apres FROM ouvrage_categorie WHERE id_ouvrage = 16;
ROLLBACK;

BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn)
VALUES ('Livre test', 'Auteur test', '978-2-07-999999-0')
RETURNING id_ouvrage, nb_exemplaires;
ROLLBACK;

BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 9999, 1);
ROLLBACK;

BEGIN;
INSERT INTO adherent (prenom, email) VALUES ('Test', 'nonom@example.com');
ROLLBACK;

BEGIN;
INSERT INTO ouvrage (titre, auteur) VALUES ('Sans ISBN', 'Auteur');
ROLLBACK;

BEGIN;
INSERT INTO pret (id_adherent, id_ouvrage) VALUES (1, 1);
ROLLBACK;

BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 1, 9999);
ROLLBACK;

BEGIN;
INSERT INTO ouvrage_categorie (id_ouvrage, id_categorie) VALUES (1, 9999);
ROLLBACK;

BEGIN;
INSERT INTO ouvrage_categorie (id_ouvrage, id_categorie) VALUES (1, 1);
ROLLBACK;

BEGIN;
INSERT INTO categorie (libelle, description) VALUES ('Roman', 'Doublon');
ROLLBACK;

BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn, annee_publication)
VALUES ('Futur', 'Auteur', '978-2-07-999999-0', 5000);
ROLLBACK;

BEGIN;
SELECT COUNT(*) AS pivot_avant FROM ouvrage_categorie WHERE id_categorie = 6;
DELETE FROM categorie WHERE id_categorie = 6;
SELECT COUNT(*) AS pivot_apres FROM ouvrage_categorie WHERE id_categorie = 6;
SELECT COUNT(*) AS ouvrage_16_existe FROM ouvrage WHERE id_ouvrage = 16;
ROLLBACK;

BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 11, 16)
RETURNING id_pret, date_sortie, date_retour_prevue;
ROLLBACK;

BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 11, 17)
RETURNING id_pret, date_retour_reelle;
ROLLBACK;

BEGIN;
UPDATE adherent SET statut = 'suspendu' WHERE id_adherent = 2
RETURNING id_adherent, nom, statut;
ROLLBACK;

BEGIN;
UPDATE pret SET date_retour_reelle = CURRENT_DATE WHERE id_pret = 4
RETURNING id_pret, date_retour_prevue, date_retour_reelle;
ROLLBACK;
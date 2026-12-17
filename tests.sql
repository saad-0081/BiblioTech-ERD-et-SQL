
-- =====================================================================
--- T01 : email en double (ERREUR attendue : uq_adherent_email)
BEGIN;
INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Doublon', 'yassine.alaoui@example.com');
ROLLBACK;

--- T02 : ISBN en double (ERREUR attendue : uq_ouvrage_isbn)
BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn)
VALUES ('Copie', 'Auteur', (SELECT isbn FROM ouvrage WHERE id_ouvrage = 1));
ROLLBACK;

--- T03 : supprimer un adhérent qui a des prêts (ERREUR attendue : fk_pret_adherent, RESTRICT)
BEGIN;
DELETE FROM adherent WHERE id_adherent = 1;
ROLLBACK;

--- T04 : statut par défaut (RÉUSSI attendu : statut = actif, date_inscription = aujourd hui)
BEGIN;
INSERT INTO adherent (nom, prenom, email)
VALUES ('Test', 'Defaut', 'defaut@example.com')
RETURNING id_adherent, statut, date_inscription;
ROLLBACK;

--- T05 : statut invalide (ERREUR attendue : chk_adherent_statut)'
BEGIN;
INSERT INTO adherent (nom, prenom, email, statut)
VALUES ('Test', 'Statut', 'statut@example.com', 'inactif');
ROLLBACK;

--- T06 : nombre d exemplaires négatif (ERREUR attendue : chk_ouvrage_exemplaires)'
BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn, nb_exemplaires)
VALUES ('Negatif', 'Auteur', '978-2-07-999999-0', -1);
ROLLBACK;

--- T07 : retour prévu avant la sortie (ERREUR attendue : chk_pret_retour_prevue)'
BEGIN;
INSERT INTO pret (date_sortie, date_retour_prevue, id_adherent, id_ouvrage)
VALUES ('2026-12-16', '2026-12-10', 1, 1);
ROLLBACK;

--- T08 : retour réel avant la sortie (ERREUR attendue : chk_pret_retour_reelle)'
BEGIN;
INSERT INTO pret (date_sortie, date_retour_prevue, date_retour_reelle, id_adherent, id_ouvrage)
VALUES ('2026-12-16', '2026-12-25', '2026-12-10', 1, 1);
ROLLBACK;

--- T09 : supprimer un ouvrage emprunté (ERREUR attendue : fk_pret_ouvrage, RESTRICT)'
BEGIN;
DELETE FROM ouvrage WHERE id_ouvrage = 1;
ROLLBACK;

--- T10 : supprimer un ouvrage jamais emprunté (RÉUSSI : le CASCADE vide le pivot)'
BEGIN;
SELECT COUNT(*) AS lignes_pivot_avant FROM ouvrage_categorie WHERE id_ouvrage = 16;
DELETE FROM ouvrage WHERE id_ouvrage = 16;
SELECT COUNT(*) AS lignes_pivot_apres FROM ouvrage_categorie WHERE id_ouvrage = 16;
ROLLBACK;

--- T11 : nb_exemplaires par défaut (RÉUSSI attendu : 1)'
BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn)
VALUES ('Livre test', 'Auteur test', '978-2-07-999999-0')
RETURNING id_ouvrage, nb_exemplaires;
ROLLBACK;

--- T12 : prêt pour un adhérent inexistant (ERREUR attendue : fk_pret_adherent)'
BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 9999, 1);
ROLLBACK;

--- T13 : NOT NULL, adhérent sans nom (ERREUR attendue : not-null constraint)'
BEGIN;
INSERT INTO adherent (prenom, email) VALUES ('Test', 'nonom@example.com');
ROLLBACK;

--- T14 : NOT NULL, ouvrage sans ISBN (ERREUR attendue : not-null constraint)'
BEGIN;
INSERT INTO ouvrage (titre, auteur) VALUES ('Sans ISBN', 'Auteur');
ROLLBACK;

--- T15 : NOT NULL, prêt sans date de retour prévue (ERREUR attendue : not-null constraint)'
BEGIN;
INSERT INTO pret (id_adherent, id_ouvrage) VALUES (1, 1);
ROLLBACK;

--- T16 : prêt pour un ouvrage inexistant (ERREUR attendue : fk_pret_ouvrage)'
BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 1, 9999);
ROLLBACK;

--- T17 : pivot avec une catégorie inexistante (ERREUR attendue : fk_oc_categorie)'
BEGIN;
INSERT INTO ouvrage_categorie (id_ouvrage, id_categorie) VALUES (1, 9999);
ROLLBACK;

--- T18 : pivot, même couple deux fois (ERREUR attendue : clé primaire composée)'
BEGIN;
INSERT INTO ouvrage_categorie (id_ouvrage, id_categorie) VALUES (1, 1);
ROLLBACK;

--- T19 : catégorie avec un libellé déjà existant (ERREUR attendue : uq_categorie_libelle)'
BEGIN;
INSERT INTO categorie (libelle, description) VALUES ('Roman', 'Doublon');
ROLLBACK;

--- T20 : année de publication impossible (ERREUR attendue : chk_ouvrage_annee)'
BEGIN;
INSERT INTO ouvrage (titre, auteur, isbn, annee_publication)
VALUES ('Futur', 'Auteur', '978-2-07-999999-0', 5000);
ROLLBACK;

--- T21 : supprimer une catégorie (RÉUSSI : pivot nettoyé, ouvrage conservé)'
BEGIN;
SELECT COUNT(*) AS pivot_avant FROM ouvrage_categorie WHERE id_categorie = 6;
DELETE FROM categorie WHERE id_categorie = 6;
SELECT COUNT(*) AS pivot_apres FROM ouvrage_categorie WHERE id_categorie = 6;
SELECT COUNT(*) AS ouvrage_16_existe FROM ouvrage WHERE id_ouvrage = 16;
ROLLBACK;

--- T22 : date_sortie par défaut (RÉUSSI attendu : date du jour)'
BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 11, 16)
RETURNING id_pret, date_sortie, date_retour_prevue;
ROLLBACK;

--- T23 : prêt en cours, date_retour_reelle NULL acceptée (RÉUSSI attendu)'
BEGIN;
INSERT INTO pret (date_retour_prevue, id_adherent, id_ouvrage)
VALUES (CURRENT_DATE + 14, 11, 17)
RETURNING id_pret, date_retour_reelle;
ROLLBACK;

--- T24 : suspendre un adhérent (RÉUSSI attendu : statut = suspendu)'
BEGIN;
UPDATE adherent SET statut = 'suspendu' WHERE id_adherent = 2
RETURNING id_adherent, nom, statut;
ROLLBACK;

--- T25 : enregistrer un retour (RÉUSSI attendu : date_retour_reelle = aujourd hui)'
BEGIN;
UPDATE pret SET date_retour_reelle = CURRENT_DATE WHERE id_pret = 4
RETURNING id_pret, date_retour_prevue, date_retour_reelle;
ROLLBACK;
-- Requête 1 : Voir tous les adhérents de la bibliothèque.

SELECT *
FROM adherent;


-- Requête 2 : Voir les 5 premiers adhérents actifs
-- dans l'ordre alphabétique.
SELECT nom, prenom, email
FROM adherent
WHERE statut = 'actif'
ORDER BY nom ASC
LIMIT 5;
-- Requête 3 : Voir les livres par ordre alphabétique
-- pour trouver un livre facilement.

SELECT titre, auteur, isbn
FROM ouvrage
ORDER BY titre ASC;


-- Requête 4-- Requête 4 : Voir les livres qui ne sont pas encore rendus.

SELECT *
FROM pret
WHERE date_retour_reelle IS NULL;


-- Requête 5 : Voir les 10 prêts les plus en retard
-- pour contacter les adhérents.

SELECT *
FROM pret
WHERE date_retour_prevue < CURRENT_DATE
AND date_retour_reelle IS NULL
ORDER BY date_retour_prevue ASC
LIMIT 10;

-- Requête 6 : Voir qui a emprunté un livre
-- et les dates du prêt.


SELECT a.nom, a.prenom, o.titre,
       p.date_sortie, p.date_retour_prevue
FROM pret p
INNER JOIN adherent a
    ON p.id_adherent = a.id_adherent
INNER JOIN ouvrage o
    ON p.id_ouvrage = o.id_ouvrage;

-- Requête 7 : Voir le nombre de prêts de chaque adhérent,
-- même les adhérents qui ont 0 prêt.

SELECT a.id_adherent, a.nom, a.prenom,
       COUNT(p.id_pret) AS nombre_prets
FROM adherent a
LEFT JOIN pret p
    ON a.id_adherent = p.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nombre_prets DESC;



-- Requête 8 : Voir les livres avec leurs catégories
-- pour trouver les livres facilement.

SELECT o.titre, c.libelle AS categorie
FROM ouvrage o
JOIN ouvrage_categorie oc
    ON o.id_ouvrage = oc.id_ouvrage
JOIN categorie c
    ON oc.id_categorie = c.id_categorie;


-- Requête 9 : Voir les adhérents qui ont fait
-- au moins 2 emprunts.

SELECT a.nom, a.prenom,
       COUNT(p.id_pret) AS nombre_prets
FROM adherent a
INNER JOIN pret p
    ON a.id_adherent = p.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(p.id_pret) >= 2
ORDER BY nombre_prets DESC;


-- Requête 10 : Voir le nombre total et la moyenne
-- des exemplaires par catégorie.
-- Voir seulement les catégories avec 5 exemplaires ou plus.
SELECT c.libelle AS categorie,
       SUM(o.nb_exemplaires) AS total_exemplaires,
       AVG(o.nb_exemplaires) AS moyenne_exemplaires
FROM categorie c
INNER JOIN ouvrage_categorie oc
    ON c.id_categorie = oc.id_categorie
INNER JOIN ouvrage o
    ON oc.id_ouvrage = o.id_ouvrage
GROUP BY c.id_categorie, c.libelle
HAVING SUM(o.nb_exemplaires) >= 5
ORDER BY total_exemplaires DESC;



SELECT email,COUNt(*)
FROM adherent
GROUP BY email
HAVING COUNT(*) >1;


SELECT email,COUNt(*)
FROM ouvrage
GROUP BY isbn
HAVING COUNT(*) >1;
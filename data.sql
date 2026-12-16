ROLLBACK;

BEGIN;

TRUNCATE TABLE pret, ouvrage_categorie, categorie, ouvrage, adherent
RESTART IDENTITY;

INSERT INTO adherent (nom, prenom, email, telephone)
VALUES
('Alaoui', 'Yassine', 'yassine@outlook.com', '0610123634'),
('Benali', 'Sara', 'sara@gmail.com', '0622336569'),
('Amrani', 'Omar', 'omar@gmail.com', '0675126340'),
('Idrissi', 'Salma', 'salma@gmail.com', '0656983214'),
('Bennani', 'Hamza', 'hamza@outlook.com', '0677252541'),
('El Fassi', 'Imane', 'imane@gmail.com', '0615161718'),
('Tazi', 'Adam', 'adam@outlook.com', '0698541236'),
('Mansouri', 'Aya', 'aya@gmail.com', '0647452136'),
('dasere', 'Mehdi', 'mehdi@outlook.com', '0616185245'),
('ahmed', 'slimane', 'lina@gmail.com', '0621022055');


INSERT INTO ouvrage
(titre, auteur, isbn, annee_publication, nb_exemplaires)
VALUES
('Le Petit Prince', 'Antoine de Saint-Exupéry', '9782070612758', 1943, 5),
('1984', 'George Orwell', '9780451524935', 1949, 4),
('L''Étranger', 'Albert Camus', '9782070360024', 1942, 3),
('Les Misérables', 'Victor Hugo', '9782253096344', 1862, 6),
('Candide', 'Voltaire', '9782070411872', 1759, 2),
('Germinal', 'Émile Zola', '9782253004226', 1885, 4),
('Madame Bovary', 'Gustave Flaubert', '9782253004868', 1857, 3),
('Notre-Dame de Paris', 'Victor Hugo', '9782253096337', 1831, 5),
('Le Rouge et le Noir', 'Stendhal', '9782253006084', 1830, 2),
('Bel-Ami', 'Guy de Maupassant', '9782253004240', 1885, 4),
('La Peste', 'Albert Camus', '9782070360420', 1947, 3),
('Les Fleurs du mal', 'Charles Baudelaire', '9782253007104', 1857, 2),
('Hamlet', 'William Shakespeare', '9780141396507', 1603, 5),
('Don Quichotte', 'Miguel de Cervantes', '9782070416679', 1605, 3),
('Le Père Goriot', 'Honoré de Balzac', '9782253008514', 1835, 4),
('Voyage au centre de la Terre', 'Jules Verne', '9782253006329', 1864, 6),
('Vingt mille lieues sous les mers', 'Jules Verne', '9782253006374', 1870, 5),
('Robinson Crusoé', 'Daniel Defoe', '9782253012542', 1719, 3),
('Oliver Twist', 'Charles Dickens', '9780141439747', 1838, 4),
('Le Tour du monde en 80 jours', 'Jules Verne', '9782253006299', 1872, 5);


INSERT INTO pret
(date_sortie, date_retour_prevue, date_retour_reelle, id_adherent, id_ouvrage)
VALUES
(CURRENT_DATE - 30, CURRENT_DATE - 15, NULL, 1, 1),
(CURRENT_DATE - 25, CURRENT_DATE - 10, NULL, 2, 2),
(CURRENT_DATE - 20, CURRENT_DATE - 5, NULL, 3, 3),

(CURRENT_DATE - 20, CURRENT_DATE - 5, CURRENT_DATE - 8, 4, 4),
(CURRENT_DATE - 18, CURRENT_DATE - 3, CURRENT_DATE - 3, 5, 5),
(CURRENT_DATE - 15, CURRENT_DATE - 2, CURRENT_DATE - 4, 6, 6),
(CURRENT_DATE - 12, CURRENT_DATE - 2, CURRENT_DATE - 5, 7, 7),

(CURRENT_DATE - 30, CURRENT_DATE - 15, CURRENT_DATE - 10, 8, 8),
(CURRENT_DATE - 25, CURRENT_DATE - 10, CURRENT_DATE - 2, 9, 9),

(CURRENT_DATE - 5, CURRENT_DATE + 10, NULL, 10, 10),
(CURRENT_DATE - 4, CURRENT_DATE + 11, NULL, 1, 11),
(CURRENT_DATE - 3, CURRENT_DATE + 12, NULL, 2, 12),
(CURRENT_DATE - 2, CURRENT_DATE + 13, NULL, 3, 13),
(CURRENT_DATE - 1, CURRENT_DATE + 14, NULL, 4, 14),
(CURRENT_DATE, CURRENT_DATE + 15, NULL, 5, 15);

COMMIT;

---SELECT * FROM adherent;
---SELECT * FROM ouvrage;
---SELECT * FROM pret;

SELECT
    (SELECT COUNT(*) FROM adherent) AS adherents,
    (SELECT COUNT(*) FROM ouvrage) AS ouvrages,
    (SELECT COUNT(*) FROM pret) AS prets;
/*SELECT * FROM pret
WHERE date_retour_reelle IS NULL
AND date_retour_prevue < CURRENT_DATE;
*/
/*SELECT * FROM pret
WHERE date_retour_reelle IS NOT NULL;
*/
/*SELECT *
FROM ouvrage
WHERE id_ouvrage NOT IN (
    SELECT id_ouvrage FROM pret
);
*/
/*SELECT *
FROM pret
WHERE date_retour_reelle > date_retour_prevue;
*/
/*SELECT p.*
FROM pret p
LEFT JOIN adherent a
ON p.id_adherent = a.id_adherent
WHERE a.id_adherent IS NULL;
*/

/*SELECT p.*
FROM pret p
LEFT JOIN ouvrage o
ON p.id_ouvrage = o.id_ouvrage
WHERE o.id_ouvrage IS NULL;
*/
/*SELECT oc.*
FROM ouvrage_categorie oc
LEFT JOIN ouvrage o
ON oc.id_ouvrage = o.id_ouvrage
WHERE o.id_ouvrage IS NULL;
*/
/*SELECT oc.*
FROM ouvrage_categorie oc
LEFT JOIN categorie c
ON oc.id_categorie = c.id_categorie
WHERE c.id_categorie IS NULL;
*/
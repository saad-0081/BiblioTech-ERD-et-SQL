ROLLBACK;

BEGIN;

TRUNCATE TABLE pret, ouvrage_categorie, categorie, ouvrage, adherent
RESTART IDENTITY;

INSERT INTO adherent (nom, prenom, email, telephone)
VALUES
('Alaoui', 'Yassine', 'yassine@outlook.com', '0610123634'),
('Benali', 'Sara', 'sara@gmail.com', '0622336569'),
('Amrani', 'Omar', 'omar@gmail.com', '067512634020'),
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
('2026-12-01', '2026-12-15', '2026-12-12', 1, 1),
('2026-12-02', '2026-12-16', '2026-12-15', 2, 2),
('2026-12-03', '2026-12-17', NULL, 3, 3),
('2026-12-04', '2026-12-18', '2026-12-10', 4, 4),
('2026-12-05', '2026-12-19', NULL, 5, 5),
('2026-12-06', '2026-12-20', '2026-12-12', 6, 6),
('2026-12-07', '2026-12-21', NULL, 7, 7),
('2026-12-08', '2026-12-22', '2026-12-14', 8, 8),
('2026-12-09', '2026-12-23', NULL, 9, 9),
('2026-12-10', '2026-12-24', '2026-12-14', 10, 10),
('2026-12-11', '2026-12-25', NULL, 1, 11),
('2026-12-12', '2026-12-26', '2026-12-15', 2, 12),
('2026-12-13', '2026-12-27', NULL, 3, 13),
('2026-12-14', '2026-12-28', NULL, 4, 14),
('2026-12-15', '2026-12-29', NULL, 5, 15);

COMMIT;

SELECT
    (SELECT COUNT(*) FROM adherent) AS adherents,
    (SELECT COUNT(*) FROM ouvrage) AS ouvrages,
    (SELECT COUNT(*) FROM pret) AS prets;
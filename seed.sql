-- seed.sql : des données qui piègent les requêtes fausses.
-- Les id sont attribués par IDENTITY dans l'ordre d'insertion (1, 2, 3...) :
-- on insère donc les tables dans l'ordre des clés étrangères, et les id
-- cités plus bas suivent cet ordre.
-- Semaine de référence : lundi 11 au dimanche 17 janvier 2027.

INSERT INTO genre (nom) VALUES
    ('Comédie'),          -- 1
    ('Drame'),            -- 2
    ('Animation'),        -- 3
    ('Science-fiction');  -- 4

INSERT INTO cinema (nom, adresse) VALUES
    ('Eldorado',       '21 rue Alfred de Musset, 21000 Dijon'),  -- 1
    ('Cinéma Devosge', '6 rue Devosge, 21000 Dijon'),            -- 2
    ('Cinéma Darcy',   '2 place Darcy, 21000 Dijon'),            -- 3
    ('Ciné Toison',    '3 avenue de la Toison, 21000 Dijon'),    -- 4
    ('Ciné du Port',   '4 quai du Port, 21000 Dijon');           -- 5 : aucune séance dans la semaine

INSERT INTO salle (id_cinema, nom, capacite) VALUES
    (1, 'Salle 1', 200),  -- 1
    (1, 'Salle 2',  80),  -- 2
    (2, 'Salle 1', 120),  -- 3
    (2, 'Salle 2',  60),  -- 4
    (3, 'Salle 1', 150),  -- 5
    (4, 'Salle 1', 300),  -- 6
    (4, 'Salle 2', 150),  -- 7
    (5, 'Salle 1',  90);  -- 8 : « Salle 1 » existe dans plusieurs cinémas

INSERT INTO film (titre, id_genre, duree_min, annee_sortie) VALUES
    ('Les Vacances de Léon',   1,  95, 2025),  -- 1
    ('Rire en Bourgogne',      1, 102, 2026),  -- 2
    ('Nuit blanche',           2, 118, 2024),  -- 3
    ('La Maison du lac',       2, 126, 2026),  -- 4
    ('Petit Panda',            3,  85, 2025),  -- 5
    ('Le Dragon de papier',    3,  92, 2026),  -- 6
    ('Orbite 9',               4, 140, 2026),  -- 7
    ('Les Étoiles lointaines', 4, 133, 2023),  -- 8
    ('Le Dernier Train',       2, 110, 2022),  -- 9
    ('Moutarde et Cie',        1,  98, 2026),  -- 10
    ('Le Film oublié',         2, 105, 2021);  -- 11 : aucune séance dans la semaine

INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues) VALUES
    -- cas : séances avant et après la semaine
    ( 3, 3, '2027-01-09 20:00', 8.50, 100),
    (11, 8, '2027-01-08 18:00', 6.00,  40),
    ( 7, 6, '2027-01-18 00:00', 9.00,  10),   -- lundi 00:00 : hors semaine
    ( 1, 1, '2027-01-20 15:00', 7.50,   0),   -- après, 0 place : piège pour Q2
    -- cas : séance complète (200 sur 200)
    ( 7, 1, '2027-01-12 20:00', 9.50, 200),
    -- cas : un film dans 3 cinémas (Orbite 9 : Eldorado, Ciné Toison, Cinéma Darcy)
    ( 7, 6, '2027-01-13 21:00', 10.00, 150),
    ( 7, 5, '2027-01-15 18:30',  8.00,  90),
    -- cas : deux séances ex æquo au taux le plus bas (5 % : 3/60 et 15/300)
    ( 6, 4, '2027-01-14 10:00', 5.50,   3),
    ( 1, 6, '2027-01-14 10:30', 6.50,  15),
    -- cas : prix inconnu
    (10, 2, '2027-01-15 20:00', NULL,  60),
    -- cas : dimanche 17 janvier après 20 h, prix exactement 7 (pas « moins de 7 »)
    ( 9, 5, '2027-01-17 20:45', 7.00,  70),
    -- Petit Panda : 3 séances mais dans 2 cinémas seulement (piège COUNT(*))
    ( 5, 4, '2027-01-16 14:00', 6.00,  45),
    ( 5, 4, '2027-01-17 14:00', 6.00,  55),
    ( 5, 2, '2027-01-16 16:00', 7.00,  40),
    -- autres séances de la semaine
    ( 2, 7, '2027-01-12 18:00', 8.50, 120),
    ( 2, 3, '2027-01-13 20:00', 8.50,  60),
    ( 3, 3, '2027-01-15 20:00', 6.80, 100),
    ( 4, 1, '2027-01-14 18:00', 9.00, 120),
    ( 8, 7, '2027-01-11 20:00', 8.00, 140);   -- lundi 11 : début de semaine inclus

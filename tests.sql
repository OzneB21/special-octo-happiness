-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse prix négatif
-- INSERT INTO ... ;

-- @accepte séance à prix inconnu
-- INSERT INTO ... ;
-- tests.sql : chaque bloc est annulé après son exécution.
-- Les id utilisés (cinéma 1, salle 1, film 1...) viennent de seed.sql.

-- @refuse R4 salle de capacité 0
INSERT INTO salle (id_cinema, nom, capacite) VALUES (1, 'Salle 9', 0);

-- @refuse R3 deux salles de même nom dans le même cinéma
INSERT INTO salle (id_cinema, nom, capacite) VALUES (1, 'Salle 1', 100);

-- @refuse R1 deux cinémas de même nom
INSERT INTO cinema (nom, adresse) VALUES ('Eldorado', '9 rue Inconnue, 21000 Dijon');

-- @refuse R1 cinéma sans adresse
INSERT INTO cinema (nom) VALUES ('Ciné sans adresse');

-- @refuse R2 salle d'un cinéma qui n'existe pas
INSERT INTO salle (id_cinema, nom, capacite) VALUES (99, 'Salle 1', 100);

-- @refuse R5 deux films de même titre
INSERT INTO film (titre, id_genre, duree_min, annee_sortie)
VALUES ('Orbite 9', 4, 120, 2026);

-- @refuse R6 film d'un genre qui n'existe pas
INSERT INTO film (titre, id_genre, duree_min, annee_sortie)
VALUES ('Film sans genre', 99, 100, 2026);

-- @refuse R7 film de durée négative
INSERT INTO film (titre, id_genre, duree_min, annee_sortie)
VALUES ('Film invalide', 1, -10, 2026);

-- @refuse R8 séance d'un film qui n'existe pas
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (999, 1, '2027-02-01 15:00', 8.00, 0);

-- @refuse R9 deux séances qui commencent en même temps dans la même salle
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (2, 1, '2027-01-12 20:00', 8.00, 0);

-- @refuse R10 prix négatif
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (1, 1, '2027-02-01 15:00', -5.00, 0);

-- @refuse R11 places vendues négatives
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (1, 1, '2027-02-01 15:00', 8.00, -1);

-- @refuse R12 suppression d'une salle qui a des séances (l'historique reste)
DELETE FROM salle WHERE id_salle = 1;

-- @accepte R4 salle d'une seule place
INSERT INTO salle (id_cinema, nom, capacite) VALUES (1, 'Salle 9', 1);

-- @accepte R3 même nom de salle dans un autre cinéma
INSERT INTO salle (id_cinema, nom, capacite) VALUES (3, 'Salle 2', 100);

-- @accepte R10 séance à prix inconnu
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (1, 1, '2027-02-01 15:00', NULL, 0);

-- @accepte R10 séance gratuite
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (1, 1, '2027-02-01 18:00', 0, 0);

-- @accepte R11 séance complète (salle 4 = 60 places)
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (1, 4, '2027-02-01 15:00', 7.00, 60);

-- @accepte R9 même début dans une autre salle
INSERT INTO seance (id_film, id_salle, debut, prix, places_vendues)
VALUES (2, 2, '2027-01-12 20:00', 8.00, 0);

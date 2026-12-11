-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.


-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
-- CREATE VIEW v_cinema AS SELECT ... AS cinema FROM ...;
-- CREATE VIEW v_film   AS SELECT ... AS film, ... AS genre, ... AS duree_min FROM ...;
-- CREATE VIEW v_seance AS SELECT ... AS cinema, ... AS salle, ... AS film,
--                                ... AS debut, ... AS capacite,
--                                ... AS places_vendues, ... AS prix
--                         FROM ...;


-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

CREATE TABLE cinema (
    id  INTEGER PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE salle (
    id        INTEGER PRIMARY KEY,
    cinema_id INTEGER NOT NULL,
    nom       VARCHAR(100) NOT NULL,
    capacite  INTEGER NOT NULL CHECK (capacite > 0),
    FOREIGN KEY (cinema_id) REFERENCES cinema(id),
    UNIQUE (cinema_id, nom)
);

CREATE TABLE film (
    id        INTEGER PRIMARY KEY,
    titre     VARCHAR(200) NOT NULL UNIQUE,
    genre     VARCHAR(50)  NOT NULL,
    duree_min INTEGER NOT NULL CHECK (duree_min > 0)
);

CREATE TABLE seance (
    id              INTEGER PRIMARY KEY,
    film_id         INTEGER NOT NULL,
    salle_id        INTEGER NOT NULL,
    date_heure      TIMESTAMP NOT NULL,
    prix            NUMERIC(6,2) NOT NULL CHECK (prix >= 0),
    places_vendues  INTEGER NOT NULL DEFAULT 0 CHECK (places_vendues >= 0),
    FOREIGN KEY (film_id)  REFERENCES film(id),
    FOREIGN KEY (salle_id) REFERENCES salle(id),
    UNIQUE (salle_id, date_heure)
);

CREATE VIEW v_cinema AS
SELECT c.nom AS cinema
FROM cinema c;

CREATE VIEW v_film AS
SELECT f.titre     AS film,
    f.genre     AS genre,
    f.duree_min AS duree_min
FROM film f;

CREATE VIEW v_seance AS
SELECT c.nom            AS cinema,
    sa.nom           AS salle,
    f.titre          AS film,
    se.date_heure    AS debut,
    sa.capacite      AS capacite,
    se.places_vendues AS places_vendues,
    se.prix          AS prix
FROM seance se
JOIN salle  sa ON sa.id = se.salle_id
JOIN cinema c  ON c.id  = sa.cinema_id
JOIN film   f  ON f.id  = se.film_id;


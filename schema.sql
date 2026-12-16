-- schema.sql : projet « Cinémas de Dijon » (PostgreSQL)
-- Les règles R1 à R12 sont décrites dans docs/description.md.
-- Pas de CREATE SCHEMA ni de CREATE DATABASE : le script tourne sur une base vide.

-- Cinéma : une ligne = un cinéma.
CREATE TABLE cinema (
    id_cinema integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom       text NOT NULL UNIQUE,   -- R1 : un nom unique
    adresse   text NOT NULL           -- R1 : une adresse
);

-- Salle : une ligne = une salle d'un cinéma.
CREATE TABLE salle (
    id_salle  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema integer NOT NULL REFERENCES cinema (id_cinema),   -- R2 : un seul cinéma
    nom       text NOT NULL,
    capacite  integer NOT NULL CHECK (capacite > 0),            -- R4
    -- R3 : « Salle 1 » peut exister dans deux cinémas, pas deux fois dans le même
    UNIQUE (id_cinema, nom)
);

-- Genre : table à part, car le genre n'est pas le film (R6).
-- Un texte libre laisserait passer « Comédie » et « comedie » (3FN).
CREATE TABLE genre (
    id_genre integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom      text NOT NULL UNIQUE     -- R6
);

-- Film : une ligne = un film.
CREATE TABLE film (
    id_film      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre        text NOT NULL UNIQUE,   -- R5 : le titre identifie le film
    id_genre     integer NOT NULL REFERENCES genre (id_genre),   -- R6
    duree_min    integer NOT NULL CHECK (duree_min > 0),         -- R7
    annee_sortie integer NOT NULL CHECK (annee_sortie BETWEEN 1888 AND 2100)  -- R7
);

-- Séance : une ligne = un film projeté dans une salle à un début donné.
-- Le cinéma se retrouve par la salle : pas de colonne id_cinema ici (3FN).
CREATE TABLE seance (
    id_seance      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_film        integer NOT NULL REFERENCES film (id_film),     -- R8
    id_salle       integer NOT NULL REFERENCES salle (id_salle),   -- R8
    debut          timestamp NOT NULL,
    -- R10 : NULL = prix à confirmer. Un CHECK qui vaut NULL ne refuse pas :
    -- la séance à prix inconnu reste programmée.
    prix           numeric(5,2) CHECK (prix >= 0),
    -- R11 : NOT NULL, car « 0 vendue » et « on ne sait pas » sont deux choses
    places_vendues integer NOT NULL DEFAULT 0 CHECK (places_vendues >= 0),
    -- R9 : une salle ne commence pas deux séances au même moment
    UNIQUE (id_salle, debut)
);
-- R12 : aucune suppression en cascade, les séances passées restent.
-- Limites (voir docs/description.md) : places_vendues <= capacité n'est pas
-- imposé par la base. Requête de contrôle, qui doit rendre 0 ligne :
--   SELECT * FROM v_seance WHERE places_vendues > capacite;


-- ---------------------------------------------------------------------
-- Contrat imposé : trois vues, avec exactement ces noms de colonnes.
-- ---------------------------------------------------------------------
CREATE VIEW v_cinema AS
SELECT nom AS cinema
FROM cinema;

CREATE VIEW v_film AS
SELECT f.titre AS film, g.nom AS genre, f.duree_min
FROM film f
JOIN genre g ON g.id_genre = f.id_genre;

CREATE VIEW v_seance AS
SELECT c.nom AS cinema, sa.nom AS salle, f.titre AS film, s.debut,
       sa.capacite, s.places_vendues, s.prix
FROM seance s
JOIN salle  sa ON sa.id_salle  = s.id_salle
JOIN cinema c  ON c.id_cinema  = sa.id_cinema
JOIN film   f  ON f.id_film    = s.id_film;

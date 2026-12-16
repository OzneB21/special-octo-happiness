-- queries.sql : Q1 à Q5, une requête par marqueur.
-- Semaine : debut >= '2027-01-11' et debut < '2027-01-18' (dimanche 17 soir compris).

-- Q1 Séances de la semaine et prix moyen, par cinéma
--  (cinema, nb_seances, prix_moyen)
-- À la main : Eldorado 4 | 8.50 ; Cinéma Devosge 5 | 6.56 ; Cinéma Darcy 2 | 7.50 ;
-- Ciné Toison 4 | 8.25 ; Ciné du Port 0 | NULL (la séance du lundi 18 à 00:00 n'est pas comptée).
-- Le filtre de dates est dans le ON : dans le WHERE, le cinéma sans séance disparaîtrait.
-- COUNT(s.debut) et non COUNT(*) : la ligne vide du cinéma du Port compterait 1.
SELECT c.cinema,
       COUNT(s.debut)           AS nb_seances,
       ROUND(AVG(s.prix), 2)    AS prix_moyen
FROM v_cinema c
LEFT JOIN v_seance s ON s.cinema = c.cinema
                    AND s.debut >= '2027-01-11'
                    AND s.debut <  '2027-01-18'
GROUP BY c.cinema
ORDER BY c.cinema;

-- Q2 Séance(s) de la semaine la moins remplie(s), ex æquo compris
--  (cinema, salle, film, debut, taux_remplissage)
-- À la main : deux séances à 5.00 % (3/60 et 15/300).
-- 100.0 : sans lui, la division est entière. WITH TIES garde les ex æquo,
-- et le tri porte sur le taux non arrondi.
SELECT cinema, salle, film, debut,
       ROUND(places_vendues * 100.0 / capacite, 2) AS taux_remplissage
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
ORDER BY places_vendues * 100.0 / capacite
FETCH FIRST 1 ROWS WITH TIES;

-- Q3 Films projetés dans la semaine dans au moins 3 cinémas
--  (film, nb_cinemas)
-- À la main : Orbite 9 passe dans 3 cinémas. Petit Panda a 3 séances mais 2 cinémas.
-- COUNT(DISTINCT cinema) et non COUNT(*) : on compte des cinémas, pas des séances.
SELECT film, COUNT(DISTINCT cinema) AS nb_cinemas
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
GROUP BY film
HAVING COUNT(DISTINCT cinema) >= 3
ORDER BY nb_cinemas DESC, film;

-- Q4 Films sans séance à moins de 7 € dans la semaine, films sans séance compris
--  (film)
-- À la main : tous les films sauf Le Dragon de papier (5.50), Les Vacances de Léon (6.50),
-- Petit Panda (6.00), Nuit blanche (6.80).
-- NOT EXISTS (anti-jointure) : un film sans séance n'a rien à trouver, il est gardé.
-- Le prix inconnu n'est jamais « < 7 » : la séance à prix NULL ne retire pas son film.
SELECT f.film
FROM v_film f
WHERE NOT EXISTS (
    SELECT 1
    FROM v_seance s
    WHERE s.film = f.film
      AND s.debut >= '2027-01-11' AND s.debut < '2027-01-18'
      AND s.prix < 7
)
ORDER BY f.film;

-- Q5 Les 3 films qui ont vendu le plus de places dans la semaine, ex æquo compris
--  (film, places_vendues)
-- À la main : Orbite 9 440, Rire en Bourgogne 180, puis 140 pour Petit Panda
-- et Les Étoiles lointaines : 4 lignes, car deux films se partagent la 3e place.
SELECT film, SUM(places_vendues) AS places_vendues
FROM v_seance
WHERE debut >= '2027-01-11' AND debut < '2027-01-18'
GROUP BY film
ORDER BY SUM(places_vendues) DESC
FETCH FIRST 3 ROWS WITH TIES;

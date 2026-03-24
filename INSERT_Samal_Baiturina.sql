-- ============================================================================
-- TASK 1: Add favorite films (Interstellar and Dune)
-- ============================================================================
INSERT INTO film (title, description, release_year, language_id, rental_duration, rental_rate, replacement_cost, rating)
VALUES 
('INTERSTELLAR', 'A team of explorers travel through a wormhole in space in an attempt to ensure mankinds survival.', 2014, 1, 14, 4.99, 19.99, 'PG-13'),
('DUNE', 'Feature adaptation of Frank Herberts science fiction novel, about the son of a noble family entrusted with the protection of the most valuable asset and most vital element in the galaxy.', 2021, 1, 14, 4.99, 19.99, 'PG-13');

-- ============================================================================
-- TASK 2: Add leading actors (3 for Interstellar, 3 for Dune)
-- ============================================================================
INSERT INTO actor (first_name, last_name)
VALUES 
('MATTHEW', 'MCCONAUGHEY'), ('ANNE', 'HATHAWAY'), ('JESSICA', 'CHASTAIN'),
('TIMOTHEE', 'CHALAMET'), ('REBECCA', 'FERGUSON'), ('ZENDAYA', 'COLEMAN');

-- Linking actors to Interstellar
INSERT INTO film_actor (actor_id, film_id)
SELECT a.actor_id, f.film_id
FROM actor a, film f
WHERE f.title = 'INTERSTELLAR'
  AND (a.first_name || ' ' || a.last_name) IN ('MATTHEW MCCONAUGHEY', 'ANNE HATHAWAY', 'JESSICA CHASTAIN');

-- Linking actors to Dune
INSERT INTO film_actor (actor_id, film_id)
SELECT a.actor_id, f.film_id
FROM actor a, film f
WHERE f.title = 'DUNE'
  AND (a.first_name || ' ' || a.last_name) IN ('TIMOTHEE CHALAMET', 'REBECCA FERGUSON', 'ZENDAYA COLEMAN');

-- ============================================================================
-- TASK 3: Add to inventory (multiple copies for both movies)
-- ============================================================================
-- Adding Interstellar to Store 1 and 2
INSERT INTO inventory (film_id, store_id)
SELECT film_id, 1 FROM film WHERE title = 'INTERSTELLAR';
INSERT INTO inventory (film_id, store_id)
SELECT film_id, 2 FROM film WHERE title = 'INTERSTELLAR';

-- Adding Dune to Store 1 and 2
INSERT INTO inventory (film_id, store_id)
SELECT film_id, 1 FROM film WHERE title = 'DUNE';
INSERT INTO inventory (film_id, store_id)
SELECT film_id, 2 FROM film WHERE title = 'DUNE';
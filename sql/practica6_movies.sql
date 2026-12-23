-- Ejercicio 3: Entre 90 y 100 minutos y nota mayor que 8 (esperado: 5 filas)
SELECT title, runtime, vote_average
FROM movies
WHERE runtime BETWEEN 90 AND 100
  AND vote_average > 8
ORDER BY runtime DESC, title ASC;

-- Ejercicio 4: Idioma distinto de en/fr/es y presupuesto > 50 millones (esperado: 6 filas)
SELECT title, original_language, budget
FROM movies
WHERE original_language NOT IN ('en', 'fr', 'es')
  AND budget > 50000000
ORDER BY budget DESC;

-- Ejercicio 7: Ficha de El Señor de los Anillos y El Hobbit (esperado: 6 filas)
SELECT UPPER(title) || ' (' || SUBSTR(release_date, 1, 4) || ')' AS ficha,
       vote_average
FROM movies
WHERE title LIKE 'The Lord of the Rings%'
   OR title LIKE 'The Hobbit%'
ORDER BY release_date;

-- Ejercicio 11: Películas por duración (esperado: 3 filas)
WITH clasificacion AS (
    SELECT CASE
               WHEN runtime < 90   THEN 'Corta'
               WHEN runtime <= 120 THEN 'Normal'
               ELSE 'Larga'
           END AS duracion
    FROM movies
    WHERE runtime IS NOT NULL
      AND runtime > 0
)
SELECT duracion, COUNT(*) AS peliculas
FROM clasificacion
GROUP BY duracion
ORDER BY peliculas DESC;

-- Ejercicio 19: Idiomas con al menos 20 películas y nota media superior a la general (esperado: 4 filas)
SELECT original_language,
       COUNT(*) AS peliculas,
       ROUND(AVG(vote_average), 2) AS nota
FROM movies
GROUP BY original_language
HAVING COUNT(*) >= 20
   AND AVG(vote_average) > (SELECT AVG(vote_average) FROM movies)
ORDER BY nota DESC;

-- Ejercicio 20: Consulta corregida (esperado: 5 filas)
-- Errores de la consulta original:
-- 1) "title" no puede ir en el SELECT: al agrupar por idioma hay muchas películas
--    por grupo y no se sabe qué título mostrar. Se elimina.
-- 2) "WHERE media > 6": WHERE se aplica fila a fila, antes de agrupar, así que no
--    puede usar una media (ni su alias). Los filtros sobre AVG van en HAVING.
-- 3) "runtime = NULL" nunca es verdadero: NULL no se compara con "=", se usa IS NULL /
--    IS NOT NULL. Además la lógica estaba al revés: se piden películas CON duración
--    conocida y mayor que 0.
-- 4) Faltaba la condición de al menos 20 películas: HAVING COUNT(*) >= 20.
SELECT original_language,
       AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL
  AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media DESC;
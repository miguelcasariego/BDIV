-- Ejercicio 1: Película con el presupuesto más alto
SELECT title, budget, revenue, release_date, vote_average
FROM movies
WHERE budget = (SELECT MAX(budget) FROM movies);

-- Ejercicio 2: Número de películas por calificación
SELECT
    CASE
        WHEN vote_average < 5 THEN 'mala'
        WHEN vote_average < 7 THEN 'regular'
        ELSE 'buena'
    END AS calificacion,
    COUNT(*) AS cantidad_peliculas
FROM movies
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;

-- Ejercicio 3: Películas con votación superior a la media de su idioma
WITH idiomas_promedio AS (
    SELECT
        original_language,
        ROUND(AVG(vote_average), 2) AS promedio_idioma
    FROM movies
    GROUP BY original_language
)
SELECT
    m.title,
    m.original_language,
    m.vote_average,
    i.promedio_idioma
FROM movies m
JOIN idiomas_promedio i
    ON m.original_language = i.original_language
WHERE m.vote_average > i.promedio_idioma
ORDER BY m.vote_average DESC;
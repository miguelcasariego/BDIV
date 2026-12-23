-- Ejercicio 1: Países de Europa por población (esperado: 46 filas)
SELECT name, population
FROM country
WHERE continent = 'Europe'
ORDER BY population DESC;

-- Ejercicio 2: Regiones de África sin repetir (esperado: 5 filas)
SELECT DISTINCT region
FROM country
WHERE continent = 'Africa'
ORDER BY region;

-- Ejercicio 6: Países de Oceanía sin año de independencia (esperado: 14 filas)
SELECT name, continent
FROM country
WHERE continent = 'Oceania'
  AND indepyear IS NULL
ORDER BY name;

-- Ejercicio 9: Países con más de 100 ciudades (esperado: 8 filas)
SELECT countrycode,
       COUNT(*) AS ciudades,
       SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;

-- Ejercicio 10: Ciudades de más de 8 millones con su país (esperado: 10 filas)
SELECT ci.name AS ciudad,
       co.name AS pais,
       ci.population
FROM city ci
INNER JOIN country co ON ci.countrycode = co.code
WHERE ci.population > 8000000
ORDER BY ci.population DESC;

-- Ejercicio 13: Idiomas oficiales en al menos 5 países (esperado: 6 filas)
SELECT language,
       COUNT(*) AS paises
FROM countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY paises DESC, language ASC;

-- Ejercicio 14: Países con población superior a la media (esperado: 38 filas)
SELECT name, population
FROM country
WHERE population > (SELECT AVG(population) FROM country)
ORDER BY population DESC;

-- Ejercicio 15: Países africanos con esperanza de vida superior a la media de su continente (esperado: 22 filas)
WITH media_continente AS (
    SELECT continent,
           ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT c.name,
       c.continent,
       c.lifeexpectancy,
       m.esperanza_media
FROM country c
JOIN media_continente m ON c.continent = m.continent
WHERE c.continent = 'Africa'
  AND c.lifeexpectancy > m.esperanza_media
ORDER BY c.lifeexpectancy DESC;

-- Ejercicio 16: Países de Sudamérica con nº de ciudades e idiomas (esperado: 14 filas)
WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT co.name,
       ci.num_ciudades,
       i.num_idiomas
FROM country co
JOIN ciudades ci ON ci.countrycode = co.code
JOIN idiomas i   ON i.countrycode  = co.code
WHERE co.continent = 'South America'
ORDER BY ci.num_ciudades DESC;
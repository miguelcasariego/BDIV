-- Ejercicio 5: Operadores que empiezan por 'Air' con al menos 100 fallecidos (esperado: 12 filas)
SELECT operator, fatalities, location
FROM crash
WHERE operator LIKE 'Air%'
  AND fatalities >= 100
ORDER BY fatalities DESC;

-- Ejercicio 8: Años con al menos 80 accidentes (esperado: 17 filas)
-- datecrash es texto MM/DD/AAAA: el año son los caracteres 7 a 10
SELECT SUBSTR(datecrash, 7, 4) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY anio
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;

-- Ejercicio 12: Total de accidentes, con y sin número de vuelo (esperado: 1 fila)
SELECT COUNT(*) AS accidentes,
       COUNT(flight_number) AS con_vuelo,
       COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash;

-- Ejercicio 17: Accidentes por categoría de supervivientes (esperado: 3 filas)
SELECT categoria, COUNT(*) AS accidentes
FROM (
    SELECT CASE
               WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
               WHEN fatalities = aboard          THEN 'Sin supervivientes'
               ELSE 'Con supervivientes'
           END AS categoria
    FROM crash
) t
GROUP BY categoria
ORDER BY accidentes DESC;

-- Ejercicio 18: Operadores con al menos 30 accidentes y su media de fallecidos (esperado: 17 filas)
SELECT operator,
       COUNT(*) AS accidentes,
       ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;
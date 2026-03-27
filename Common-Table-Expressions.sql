-- En MySQL, un CTE (Common Table Expression) —o Expresión de Tabla Común— es una consulta 
-- temporal con nombre que puedes definir al inicio de una sentencia SQL 
-- usando la palabra clave WITH, y luego reutilizar dentro de esa misma consulta.

-- SINTAXIS BASICA
WITH nombre_cte AS (
    SELECT columna1, columna2
    FROM tabla
    WHERE condicion
)
SELECT *
FROM nombre_cte;

-- EJEMPLO SIMPLE
WITH promedio_salario AS (
    SELECT AVG(salario) AS promedio
    FROM empleados
)
SELECT e.nombre, e.salario
FROM empleados e, promedio_salario p
WHERE e.salario > p.promedio;


-- ROW_NUMBER, PARTITY, RANK, DENSE_RANK

--ROW_NUMBER: Asigna un número consecutivo único dentro de cada partición.
-- EJEMPLO DE ROW_NUMBER
WITH empleados_ordenados AS (
    SELECT nombre, salario,
           ROW_NUMBER() OVER (ORDER BY salario DESC) AS fila
    FROM empleados
)

WITH TODAS_SERIES AS (
	SELECT titulo, año_lanzamiento, 
	ROW_NUMBER() OVER (ORDER BY año_lanzamiento DESC) AS clasificacion_global
	FROM SERIES
)	
SELECT * FROM TODAS_SERIES;

-- PARTITION BY: Se usa para reiniciar la numeración de ROW_NUMBER, RANK o DENSE_RANK para cada grupo definido por la partición.
-- EJEMPLO DE PARTITION BY
SELECT 
    nombre,
    area,
    salario,
    ROW_NUMBER() OVER (PARTITION BY area ORDER BY salario DESC) AS fila
FROM empleados;


-- RANK: Asigna un número de rango a cada fila dentro de la partición, con empates.
-- EJEMPLO DE RANK
SELECT 
    nombre,
    area,
    salario,
    RANK() OVER (PARTITION BY area ORDER BY salario DESC) AS rango
FROM empleados;

SELECT TITULO, RATING_IMDB, 
    RANK() OVER(ORDER BY RATING_IMDB DESC) AS ranking_imdb
FROM EPISODIOS;

-- DENSE_RANK: Similar a RANK, pero sin saltos en la numeración.
-- EJEMPLOS DE DENSE_RANK
SELECT 
    nombre,
    area,
    salario,
    DENSE_RANK() OVER (PARTITION BY area ORDER BY salario DESC) AS rango
FROM empleados;

SELECT TITULO, RATING_IMDB, 
    DENSE_RANK() OVER(ORDER BY RATING_IMDB DESC) AS ranking_imdb
FROM EPISODIOS;
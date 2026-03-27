-- Ejemplo de subconsulta en MySQL
-- Supongamos que tenemos dos tablas: 'empleados' y 'departamentos'
-- Tabla 'empleados'
-- id | nombre | departamento_id
-- 1  | Juan   | 1
-- 2  | Ana    | 2
-- Tabla 'departamentos'
-- id | nombre
-- 1  | Ventas
-- 2  | Marketing
-- Queremos obtener los nombres de los empleados que trabajan en el departamento de 'Ventas'
SELECT nombre
FROM empleados
WHERE departamento_id = (SELECT id FROM departamentos WHERE nombre = 'Ventas');


-- Otro ejemplo de subconsulta:
SELECT * FROM episodios
WHERE serie_id = (SELECT serie_id FROM series WHERE titulo = 'Breaking Bad');
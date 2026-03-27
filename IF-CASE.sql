-- EJEMPLO DE COMO SE USA EL IF-CASE EN MYSQL

-- IF (SINTAXIS)
SELECT IF(condición, valor_si_verdadero, valor_si_falso) AS resultado;
-- CASE (SINTAXIS)
SELECT
CASE 
    WHEN condición1 THEN resultado1
    WHEN condición2 THEN resultado2
    ELSE resultado_por_defecto
END AS resultado;

-- EJEMPLOS
-- CASO CASE
SELECT nombre, YEAR(fecha_nacimiento) AS año_nacimiento,
CASE 
    WHEN YEAR(fecha_nacimiento) < 1990 THEN 'Generación X'
    WHEN YEAR(fecha_nacimiento) >= 1990 AND YEAR(fecha_nacimiento) < 2000 THEN 'Generación Y'
    ELSE 'Generación Z'
END AS generacion
FROM empleados;

-- CASO IF 
SELECT nombre, 
YEAR(fecha_nacimiento) AS año_nacimiento,
IF(YEAR(fecha_nacimiento) < 1990, 'Generación X', 
   IF(YEAR(fecha_nacimiento) >= 1990 AND YEAR(fecha_nacimiento) < 2000, 'Generación Y', 'Generación Z')) AS generacion  
FROM empleados;
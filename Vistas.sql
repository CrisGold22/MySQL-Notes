-- 1. CREAR UNA VISTA SIMPLE
CREATE VIEW vista_empleados_activos AS
SELECT id, nombre, departamento, salario
FROM empleados
WHERE estado = 'activo';

-- 2. CREAR UNA VISTA CON AGREGACIÓN
CREATE VIEW vista_salarios_por_depto AS
SELECT departamento, COUNT(*) as total_empleados, AVG(salario) as salario_promedio
FROM empleados
GROUP BY departamento;

-- 3. CONSULTAR UNA VISTA (como una tabla normal)
SELECT * FROM vista_empleados_activos;

-- 4. CREAR VISTA CON JOIN
CREATE VIEW vista_empleados_proyectos AS
SELECT e.nombre, p.nombre_proyecto, a.fecha_asignacion
FROM empleados e
INNER JOIN asignaciones a ON e.id = a.empleado_id
INNER JOIN proyectos p ON a.proyecto_id = p.id;

-- 5. MODIFICAR UNA VISTA
ALTER VIEW vista_empleados_activos AS
SELECT id, nombre, departamento, salario, fecha_contratacion
FROM empleados
WHERE estado = 'activo';

-- 6. ELIMINAR UNA VISTA
DROP VIEW vista_empleados_activos;

-- 7. VER VISTAS DISPONIBLES
SHOW FULL TABLES WHERE TABLE_TYPE LIKE 'VIEW';

-- 8. VER CÓDIGO DE UNA VISTA
SHOW CREATE VIEW vista_empleados_activos;
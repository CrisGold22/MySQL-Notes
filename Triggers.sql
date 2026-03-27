-- Crear tabla de auditoría
CREATE TABLE empleados_auditoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    accion VARCHAR(50),
    fecha_cambio DATETIME DEFAULT CURRENT_TIMESTAMP,
    salario_anterior DECIMAL(10,2),
    salario_nuevo DECIMAL(10,2)
);

-- Crear tabla de empleados
CREATE TABLE empleados (
    id INT PRIMARY KEY,
    nombre VARCHAR(100),
    salario DECIMAL(10,2)
);

-- Trigger para registrar cambios de salario
DELIMITER //
CREATE TRIGGER tr_actualizar_salario
AFTER UPDATE ON empleados
FOR EACH ROW
BEGIN
    IF NEW.salario <> OLD.salario THEN
        INSERT INTO empleados_auditoria 
        (id_empleado, accion, salario_anterior, salario_nuevo)
        VALUES (NEW.id, 'ACTUALIZACIÓN', OLD.salario, NEW.salario);
    END IF;
END//
DELIMITER ;

-- Trigger para validar salario antes de insertar
DELIMITER //
CREATE TRIGGER tr_validar_salario
BEFORE INSERT ON empleados
FOR EACH ROW
BEGIN
    IF NEW.salario < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El salario no puede ser negativo';
    END IF;
END//
DELIMITER ;
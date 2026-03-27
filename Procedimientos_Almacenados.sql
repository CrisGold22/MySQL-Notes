-- ============================================================================
-- PROCEDIMIENTOS ALMACENADOS EN MYSQL
-- ============================================================================

-- 1. SINTAXIS BÁSICA - CREAR UN PROCEDIMIENTO SIMPLE
DELIMITER //
CREATE PROCEDURE nombre_procedimiento()
BEGIN
    SELECT 'Hola desde un procedimiento';
END//
DELIMITER ;

-- 2. LLAMAR UN PROCEDIMIENTO
CALL nombre_procedimiento();

-- 3. PROCEDIMIENTO CON PARÁMETROS (IN - entrada)
DELIMITER //
CREATE PROCEDURE obtener_usuario(IN user_id INT)
BEGIN
    SELECT * FROM usuarios WHERE id = user_id;
END//
DELIMITER ;

CALL obtener_usuario(5);

-- 4. PARÁMETRO OUT (salida)
DELIMITER //
CREATE PROCEDURE contar_usuarios(OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total FROM usuarios;
END//
DELIMITER ;

CALL contar_usuarios(@cantidad);
SELECT @cantidad;

-- 5. PARÁMETRO INOUT (entrada y salida)
DELIMITER //
CREATE PROCEDURE incrementar_valor(INOUT valor INT)
BEGIN
    SET valor = valor + 10;
END//
DELIMITER ;

SET @numero = 5;
CALL incrementar_valor(@numero);
SELECT @numero; -- Resultado: 15

-- 6. PROCEDIMIENTO CON VARIABLES LOCALES
DELIMITER //
CREATE PROCEDURE calcular_descuento(IN precio DECIMAL, IN porcentaje INT, OUT resultado DECIMAL)
BEGIN
    DECLARE descuento DECIMAL(10,2);
    SET descuento = precio * (porcentaje / 100);
    SET resultado = precio - descuento;
END//
DELIMITER ;

CALL calcular_descuento(100, 15, @precio_final);
SELECT @precio_final;

-- 7. PROCEDIMIENTO CON CONDICIONALES (IF)
DELIMITER //
CREATE PROCEDURE categorizar_edad(IN edad INT, OUT categoria VARCHAR(20))
BEGIN
    IF edad < 18 THEN
        SET categoria = 'Menor de edad';
    ELSEIF edad >= 18 AND edad < 65 THEN
        SET categoria = 'Adulto';
    ELSE
        SET categoria = 'Adulto mayor';
    END IF;
END//
DELIMITER ;

CALL categorizar_edad(25, @cat);
SELECT @cat;

-- 8. PROCEDIMIENTO CON CASE
DELIMITER //
CREATE PROCEDURE obtener_nivel(IN puntos INT, OUT nivel VARCHAR(20))
BEGIN
    CASE
        WHEN puntos >= 90 THEN SET nivel = 'Excelente';
        WHEN puntos >= 75 THEN SET nivel = 'Bueno';
        WHEN puntos >= 60 THEN SET nivel = 'Aceptable';
        ELSE SET nivel = 'Insuficiente';
    END CASE;
END//
DELIMITER ;

-- 9. PROCEDIMIENTO CON BUCLE WHILE
DELIMITER //
CREATE PROCEDURE generar_numeros(IN limite INT)
BEGIN
    DECLARE contador INT DEFAULT 1;
    WHILE contador <= limite DO
        SELECT contador;
        SET contador = contador + 1;
    END WHILE;
END//
DELIMITER ;

-- 10. PROCEDIMIENTO CON BUCLE REPEAT
DELIMITER //
CREATE PROCEDURE sumar_hasta(IN numero INT, OUT suma INT)
BEGIN
    DECLARE contador INT DEFAULT 0;
    SET suma = 0;
    REPEAT
        SET suma = suma + contador;
        SET contador = contador + 1;
    UNTIL contador > numero
    END REPEAT;
END//
DELIMITER ;

-- 11. PROCEDIMIENTO CON MANEJO DE ERRORES (TRY-CATCH)
DELIMITER //
CREATE PROCEDURE insertar_usuario(IN nombre VARCHAR(100), IN email VARCHAR(100))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error al insertar usuario' AS mensaje;
    END;
    
    INSERT INTO usuarios (nombre, email) VALUES (nombre, email);
    SELECT 'Usuario insertado correctamente' AS mensaje;
END//
DELIMITER ;

-- 12. PROCEDIMIENTO QUE DEVUELVE MÚLTIPLES FILAS
DELIMITER //
CREATE PROCEDURE obtener_usuarios_activos()
BEGIN
    SELECT id, nombre, email FROM usuarios WHERE estado = 'activo';
END//
DELIMITER ;

CALL obtener_usuarios_activos();

-- 13. VER PROCEDIMIENTOS EXISTENTES
SHOW PROCEDURE STATUS WHERE db = 'nombre_base_datos';
SHOW CREATE PROCEDURE nombre_procedimiento;

-- 14. MODIFICAR UN PROCEDIMIENTO (se debe eliminar y recrear)
DROP PROCEDURE IF EXISTS nombre_procedimiento;

-- 15. ELIMINAR UN PROCEDIMIENTO
DROP PROCEDURE nombre_procedimiento;

-- 16. PROCEDIMIENTO CON TRANSACCIONES
DELIMITER //
CREATE PROCEDURE transferencia(IN cuenta_origen INT, IN cuenta_destino INT, IN monto DECIMAL)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error en la transacción' AS mensaje;
    END;
    
    START TRANSACTION;
    UPDATE cuentas SET saldo = saldo - monto WHERE id = cuenta_origen;
    UPDATE cuentas SET saldo = saldo + monto WHERE id = cuenta_destino;
    COMMIT;
END//
DELIMITER ;

-- ============================================================================
-- VENTAJAS DE LOS PROCEDIMIENTOS ALMACENADOS
-- ============================================================================
/* 
1. Reutilización de código
2. Mejor rendimiento (compilado en el servidor)
3. Seguridad (validación de datos)
4. Reducción de tráfico de red
5. Abstracción de la lógica de negocio
6. Control de acceso granular
*/

-- STORED PROCEDURES FUNCTIONS

-- SINTAXIS BASICA PARA CREAR UNA FUNCION
DELIMITER //

CREATE FUNCTION nombre_funcion(parametro TIPO)
RETURNS TIPO
DETERMINISTIC
BEGIN
    -- lógica
    RETURN valor;
END //

DELIMITER ;

-- EJEMPLO SIMPLE DE FUNCION
DELIMITER //

CREATE FUNCTION duplicar(numero INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN numero * 2;
END //

DELIMITER ;

-- USO DE LA FUNCION
SELECT duplicar(5); -- 10

-- OTRO EJEMPLO DE FUNCION PARA CALCULAR EL IMPUESTO SOBRE UN SALARIO
DELIMITER //

CREATE FUNCTION calcular_impuesto(salario DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salario * 0.18;
END //

DELIMITER ;

-- USO DE LA FUNCION
SELECT nombre, calcular_impuesto(salario)
FROM empleados;
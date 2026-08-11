CREATE DATABASE IF NOT EXISTS tienda_virtual;

USE tienda_virtual;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

INSERT INTO productos (nombre, precio) VALUES
('Teclado mecánico', 120000.00),
('Mouse inalámbrico', 75000.00),
('Audífonos Bluetooth', 150000.00),
('Monitor', 650000.00),
('Webcam', 180000.00);

SELECT * FROM productos;

DELIMITER //

CREATE PROCEDURE venderProducto(
    IN id_producto INT,
    INOUT beneficio INT
)
BEGIN
    DECLARE precio_producto DECIMAL(10, 2);

    SELECT precio
    INTO precio_producto
    FROM productos
    WHERE id = id_producto;

    SET beneficio = beneficio + precio_producto;

END//

DELIMITER ;

SET @beneficioTotal = 0;

CALL venderProducto(1, @beneficioTotal);

CALL venderProducto(3, @beneficioTotal);

SELECT @beneficioTotal AS beneficio_total;


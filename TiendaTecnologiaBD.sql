/* =====================================================================
   TALLER PRÁCTICO: SENTENCIAS SQL: DDL, DML Y DQL
   Base de datos: TiendaTecnologiaBD  |  Motor: MySQL (Workbench)
   Ejecutar UNA sola vez sobre una base de datos limpia.
   Orden: DDL -> DML -> DQL
   ===================================================================== */

-- (Opcional) Si necesita repetir la ejecución desde cero:
-- DROP DATABASE IF EXISTS TiendaTecnologiaBD;

/* =====================================================================
   NIVEL 1. DDL - Modelo de estructura básica
   ===================================================================== */

-- Ejercicio 1: Crear la base de datos (sin error si ya existe)
CREATE DATABASE IF NOT EXISTS TiendaTecnologiaBD
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Ejercicio 2: Seleccionar la base de datos
USE TiendaTecnologiaBD;

-- Ejercicio 3: Crear la tabla Categoria
CREATE TABLE Categoria (
    CategoriaID     INT          NOT NULL AUTO_INCREMENT,
    NombreCategoria VARCHAR(60)  NOT NULL,
    Descripcion     VARCHAR(150),
    CONSTRAINT pk_categoria PRIMARY KEY (CategoriaID)
) ENGINE = InnoDB;

-- Ejercicio 4: Crear la tabla Producto con clave foránea a Categoria
CREATE TABLE Producto (
    ProductoID     INT            NOT NULL AUTO_INCREMENT,
    NombreProducto VARCHAR(100)   NOT NULL,
    Marca          VARCHAR(50),
    Precio         DECIMAL(10,2)  NOT NULL,
    Stock          INT            NOT NULL DEFAULT 0,
    CategoriaID    INT            NOT NULL,
    CONSTRAINT pk_producto PRIMARY KEY (ProductoID),
    CONSTRAINT fk_producto_categoria FOREIGN KEY (CategoriaID)
        REFERENCES Categoria (CategoriaID)
) ENGINE = InnoDB;

/* =====================================================================
   NIVEL 2. DML - DATOS BÁSICOS
   ===================================================================== */

-- Ejercicio 5: Insertar cinco categorías
INSERT INTO Categoria (NombreCategoria, Descripcion) VALUES
('Computadores',   'Portátiles y computadores de escritorio'),
('Periféricos',    'Mouse, teclados y demás accesorios de entrada'),
('Almacenamiento', 'Memorias USB, discos duros y unidades SSD'),
('Telefonía',      'Teléfonos celulares y accesorios'),
('Redes',          'Routers, switches y equipos de conectividad');

-- Verificación del ejercicio 5
SELECT * FROM Categoria;

-- Ejercicio 6: Insertar ocho productos
-- (CategoriaID: 1 Computadores, 2 Periféricos, 3 Almacenamiento, 4 Telefonía, 5 Redes)
INSERT INTO Producto (NombreProducto, Marca, Precio, Stock, CategoriaID) VALUES
('Computador Lenovo IdeaPad 3', 'Lenovo',   2200000.00, 15, 1),
('Computador HP Pavilion',      'HP',        3100000.00,  8, 1),
('Mouse inalámbrico M170',      'Logitech',    55000.00, 40, 2),
('Teclado Logitech K380',       'Logitech',   140000.00, 25, 2),
('Memoria USB 64GB',            'Kingston',    35000.00, 60, 3),
('Disco duro externo 1TB',      'Seagate',    270000.00, 12, 3),
('Celular Galaxy A15',          'Samsung',    750000.00, 18, 4),
('Router Archer C6',            'TP-Link',    180000.00, 25, 5);

-- Verificación del ejercicio 6
SELECT * FROM Producto;

-- Ejercicio 7 (previo): desactivar el modo seguro de Workbench (Error 1175),
-- que exige una columna clave en el WHERE de UPDATE/DELETE.
SET SQL_SAFE_UPDATES = 0;

-- Ejercicio 7: Modificar el precio del 'Mouse inalámbrico M170' a $70.000
UPDATE Producto
SET Precio = 70000.00
WHERE NombreProducto = 'Mouse inalámbrico M170';

-- Verificación del ejercicio 7
SELECT ProductoID, NombreProducto, Precio
FROM Producto
WHERE NombreProducto = 'Mouse inalámbrico M170';

-- Ejercicio 8: Actualizar el stock del 'Router Archer C6' a 10 unidades
UPDATE Producto
SET Stock = 10
WHERE NombreProducto = 'Router Archer C6';

-- Verificación del ejercicio 8
SELECT ProductoID, NombreProducto, Stock
FROM Producto
WHERE NombreProducto = 'Router Archer C6';

-- Ejercicio 9: Eliminar el producto 'Memoria USB 64GB'
DELETE FROM Producto
WHERE NombreProducto = 'Memoria USB 64GB';

-- Reactivar el modo seguro
SET SQL_SAFE_UPDATES = 1;

-- Verificación del ejercicio 9 (debe devolver 7 filas)
SELECT * FROM Producto;

/* =====================================================================
   NIVEL 3. DQL - CONSULTAS BÁSICAS
   ===================================================================== */

-- Ejercicio 10: Consultar todos los registros de la tabla Categoria
SELECT * FROM Categoria;

-- Ejercicio 11: Consultar todos los productos
SELECT * FROM Producto;

-- Ejercicio 12: Mostrar únicamente nombre, marca y precio de los productos
SELECT NombreProducto, Marca, Precio
FROM Producto;

-- Ejercicio 13: Productos con precio superior a $200.000
SELECT *
FROM Producto
WHERE Precio > 200000;

-- Ejercicio 14: Productos con stock menor o igual a 10 unidades
SELECT *
FROM Producto
WHERE Stock <= 10;

-- Ejercicio 15: Productos de la marca 'Logitech'
SELECT *
FROM Producto
WHERE Marca = 'Logitech';

-- Ejercicio 16: Productos con precio entre $100.000 y $1.000.000
SELECT *
FROM Producto
WHERE Precio BETWEEN 100000 AND 1000000;

-- Ejercicio 17: Productos cuyo nombre comienza por la letra 'C'
SELECT *
FROM Producto
WHERE NombreProducto LIKE 'C%';

-- Ejercicio 18: Todos los productos ordenados por precio de menor a mayor
SELECT *
FROM Producto
ORDER BY Precio ASC;

-- Ejercicio 19: Todos los productos ordenados por stock de mayor a menor
SELECT *
FROM Producto
ORDER BY Stock DESC;

-- Ejercicio 20: Productos de las categorías con CategoriaID 1 o 2
SELECT *
FROM Producto
WHERE CategoriaID IN (1, 2);

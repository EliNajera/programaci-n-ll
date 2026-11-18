-- Ejercicio 3: Base de datos Tienda

CREATE DATABASE Tienda;

USE Tienda;

CREATE TABLE Categoria (
    codigo INT PRIMARY KEY,
    nombre VARCHAR(50)
);

CREATE TABLE Producto (
    codigo INT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    cantidad INT,
    categoria INT,
    FOREIGN KEY (categoria) REFERENCES Categoria(codigo)
);

INSERT INTO Categoria (codigo, nombre)
VALUES (1, 'Tecnologia');

INSERT INTO Categoria (codigo, nombre)
VALUES (2, 'Accesorios');

INSERT INTO Producto (codigo, nombre, precio, cantidad, categoria)
VALUES (1, 'Teclado', 12000.00, 10, 1);

INSERT INTO Producto (codigo, nombre, precio, cantidad, categoria)
VALUES (2, 'Mouse', 6500.00, 15, 1);

INSERT INTO Producto (codigo, nombre, precio, cantidad, categoria)
VALUES (3, 'Audifonos', 9500.00, 8, 2);

SELECT * FROM Producto;

DELETE FROM Producto
WHERE codigo = 3;

SELECT * FROM Producto;
-- DROP DATABASE Tienda;
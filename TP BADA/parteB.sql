CREATE TABLE Clientes
(
    codigo_cliente INT NOT NULL,
    nombre VARCHAR(100),
    domicilio VARCHAR(150),
    provincia VARCHAR(50),

    PRIMARY KEY (codigo_cliente)
);

CREATE TABLE Productos
(
    codigo_producto INT NOT NULL,
    nombre_producto VARCHAR(100),

    PRIMARY KEY (codigo_producto)
);

CREATE TABLE Ventas
( 
	numero_factura INT NOT NULL,
	codigo_cliente INT NOT NULL,
	DATE fecha;
	
	PRIMARY KEY (numero_factura)
	
	FOREIGN KEY (codigo_cliente)
	REFERENCES Clientes(codigo_cliente)
	);
	
CREATE TABLE item_ventasa
(
   numero_factura INT NOT NULL,
   codigo_producto INT NOT NULL,
   precio DECIMAL (10, 2),
   cantidad INT,
   
   FOREIGN KEY (numero_factura, codigo_producto)
   REFERENCES Ventas (numero_factura)
   REFERENCES Productos (codigo_prodcuto)
);
 
 
SELECT MAX(cantidad) AS cantidad_maxima
FROM Item_Ventas;

SELECT SUM(cantidad) AS total_unidades
FROM Item_Ventas
WHERE codigo_producto = 'C';

SELECT p.nombre_producto,
       SUM(iv.cantidad) AS unidades_vendidas
FROM Productos p
INNER JOIN Item_Ventas iv
ON p.codigo_producto = iv.codigo_producto
GROUP BY p.nombre_producto
ORDER BY unidades_vendidas DESC;

SELECT p.nombre_producto,
       SUM(iv.cantidad) AS unidades_vendidas
FROM Productos p
INNER JOIN Item_Ventas iv
ON p.codigo_producto = iv.codigo_producto
GROUP BY p.nombre_producto
HAVING SUM(iv.cantidad) > 30
ORDER BY p.nombre_producto;

SELECT c.codigo_cliente,
       c.nombre,
       COUNT(v.numero_factura) AS compras
FROM Clientes c
INNER JOIN Ventas v
ON c.codigo_cliente = v.codigo_cliente
GROUP BY c.codigo_cliente, c.nombre
ORDER BY compras DESC;

SELECT iv.codigo_producto,
       AVG(iv.cantidad) AS promedio_unidades
FROM Ventas v
INNER JOIN Item_Ventas iv
ON v.numero_factura = iv.numero_factura
WHERE v.codigo_cliente = 1
GROUP BY iv.codigo_producto;
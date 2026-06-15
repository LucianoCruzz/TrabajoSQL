CREATE TABLE Documentos
(
    cod_documento INT NOT NULL,
    descripcion VARCHAR(50) NOT NULL,

    PRIMARY KEY (cod_documento)
);

CREATE TABLE Oficinas
(
    cod_oficina INT NOT NULL,
    codigo_director INT,
    descripcion VARCHAR(50),

    PRIMARY KEY (cod_oficina)
);

CREATE TABLE Fabricantes
(
    cod_fabricante INT NOT NULL,
    razon_social VARCHAR(100) NOT NULL,

    PRIMARY KEY (cod_fabricante)
);


CREATE TABLE Listas
(
    cod_lista INT NOT NULL,
    descripcion VARCHAR(50),
    ganancia DECIMAL(10,2),

    PRIMARY KEY (cod_lista)
);


CREATE TABLE Empleados
(
    cod_empleado INT NOT NULL,
    apellido VARCHAR(50),
    nombre VARCHAR(50),
    fecha_nacimiento DATE,
    num_doc VARCHAR(20),
    cod_jefe INT,
    cod_oficina INT,
    cod_documento INT,

    PRIMARY KEY (cod_empleado),

    FOREIGN KEY (cod_oficina)
        REFERENCES Oficinas(cod_oficina),

    FOREIGN KEY (cod_documento)
        REFERENCES Documentos(cod_documento),

    FOREIGN KEY (cod_jefe)
        REFERENCES Empleados(cod_empleado)
);


CREATE TABLE Datos_contratos
(
    cod_empleado INT NOT NULL,
    fecha_contrato DATE,
    cuota DECIMAL(12,2),
    ventas DECIMAL(12,2),

    PRIMARY KEY (cod_empleado),

    FOREIGN KEY (cod_empleado)
        REFERENCES Empleados(cod_empleado)
);

CREATE TABLE Productos
(
    cod_producto INT NOT NULL,
    descripcion VARCHAR(100),
    precio DECIMAL(10,2),
    cantidad_stock INT,
    punto_reposicion INT,
    cod_fabricante INT,

    PRIMARY KEY (cod_producto),

    FOREIGN KEY (cod_fabricante)
        REFERENCES Fabricantes(cod_fabricante)
);

CREATE TABLE Precios
(
    cod_producto INT NOT NULL,
    cod_lista INT NOT NULL,
    precio DECIMAL(10,2),

    PRIMARY KEY (cod_producto, cod_lista),

    FOREIGN KEY (cod_producto)
        REFERENCES Productos(cod_producto),

    FOREIGN KEY (cod_lista)
        REFERENCES Listas(cod_lista)
);

CREATE TABLE Clientes
(
    cod_cliente INT NOT NULL,
    cod_lista INT,
    razon_social VARCHAR(100),

    PRIMARY KEY (cod_cliente),

    FOREIGN KEY (cod_lista)
        REFERENCES Listas(cod_lista)
);

CREATE TABLE Pedidos
(
    cod_pedido INT NOT NULL,
    fecha_pedido DATE,
    cod_empleado INT,
    cod_cliente INT,

    PRIMARY KEY (cod_pedido),

    FOREIGN KEY (cod_empleado)
        REFERENCES Empleados(cod_empleado),

    FOREIGN KEY (cod_cliente)
        REFERENCES Clientes(cod_cliente)
);

CREATE TABLE Detalle_pedidos
(
    cod_pedido INT NOT NULL,
    numero_linea INT NOT NULL,
    cod_producto INT NOT NULL,
    cantidad INT,

    PRIMARY KEY (cod_pedido, numero_linea),

    FOREIGN KEY (cod_pedido)
        REFERENCES Pedidos(cod_pedido),

    FOREIGN KEY (cod_producto)
        REFERENCES Productos(cod_producto)
);

CREATE TABLE Detalle_pedidos
(
    cod_pedido INT NOT NULL,
    numero_linea INT NOT NULL,
    cod_producto INT NOT NULL,
    cantidad INT NOT NULL,

    PRIMARY KEY (cod_pedido, numero_linea),

    FOREIGN KEY (cod_pedido)
    REFERENCES Pedidos(cod_pedido),

    FOREIGN KEY (cod_producto)
    REFERENCES Productos(cod_producto)
);

SELECT DISTINCT descripcion
FROM Oficinas;

SELECT descripcion,
       precio,
       precio * 1.21 AS precio_con_iva
FROM Productos;

SELECT apellido,
       nombre,
       fecha_nacimiento,
       TIMESTAMPDIFF(YEAR, fecha_nacimiento, CURDATE()) AS edad
FROM Empleados;

SELECT *
FROM Empleados
WHERE cod_jefe IS NOT NULL;

SELECT *
FROM Clientes
WHERE razon_social LIKE 'L%'
ORDER BY cod_cliente;

SELECT *
FROM Clientes
WHERE razon_social LIKE 'L%'
ORDER BY cod_cliente;

SELECT *
FROM Pedidos
WHERE MONTH(fecha_pedido) = 3
ORDER BY fecha_pedido;

SELECT *
FROM Oficinas
WHERE codigo_director IS NULL;

SELECT *
FROM Productos
ORDER BY precio ASC
LIMIT 4;

SELECT cod_empleado
FROM Datos_contratos
ORDER BY cuota DESC
LIMIT 3;

SELECT Productos.descripcion,
       Fabricantes.razon_social,
       Productos.cantidad_stock
FROM Productos
INNER JOIN Fabricantes
ON Productos.cod_fabricante = Fabricantes.cod_fabricante
ORDER BY Fabricantes.razon_social,
         Productos.descripcion;
         
SELECT Pedidos.cod_pedido,
       Pedidos.fecha_pedido,
       Empleados.apellido,
       Clientes.razon_social
FROM Pedidos
INNER JOIN Empleados
ON Pedidos.cod_empleado = Empleados.cod_empleado
INNER JOIN Clientes
ON Pedidos.cod_cliente = Clientes.cod_cliente;

SELECT Empleados.apellido,
       Datos_contratos.cuota,
       Oficinas.descripcion
FROM Empleados
INNER JOIN Datos_contratos
ON Empleados.cod_empleado = Datos_contratos.cod_empleado
INNER JOIN Oficinas
ON Empleados.cod_oficina = Oficinas.cod_oficina
ORDER BY Datos_contratos.cuota DESC;

SELECT DISTINCT Clientes.razon_social
FROM Clientes
INNER JOIN Pedidos
ON Clientes.cod_cliente = Pedidos.cod_cliente
WHERE MONTH(Pedidos.fecha_pedido) = 4;

SELECT DISTINCT Productos.descripcion
FROM Productos
INNER JOIN Detalle_pedidos
ON Productos.cod_producto = Detalle_pedidos.cod_producto
INNER JOIN Pedidos
ON Detalle_pedidos.cod_pedido = Pedidos.cod_pedido
WHERE MONTH(Pedidos.fecha_pedido) = 3;

SELECT Empleados.apellido,
       TIMESTAMPDIFF(
           YEAR,
           Datos_contratos.fecha_contrato,
           CURDATE()
       ) AS anios
FROM Empleados
INNER JOIN Datos_contratos
ON Empleados.cod_empleado = Datos_contratos.cod_empleado
WHERE TIMESTAMPDIFF(
          YEAR,
          Datos_contratos.fecha_contrato,
          CURDATE()
      ) > 10
ORDER BY anios DESC;

SELECT Clientes.razon_social
FROM Clientes
INNER JOIN Listas
ON Clientes.cod_lista = Listas.cod_lista
WHERE Listas.descripcion = 'Mayorista'
ORDER BY Clientes.razon_social;

SELECT DISTINCT Clientes.razon_social,
                Productos.descripcion
FROM Clientes
INNER JOIN Pedidos
ON Clientes.cod_cliente = Pedidos.cod_cliente
INNER JOIN Detalle_pedidos
ON Pedidos.cod_pedido = Detalle_pedidos.cod_pedido
INNER JOIN Productos
ON Detalle_pedidos.cod_producto = Productos.cod_producto
ORDER BY Clientes.razon_social,
         Productos.descripcion;
         
SELECT Productos.descripcion,
       (Productos.punto_reposicion -
        Productos.cantidad_stock) AS cantidad_a_comprar,
       Fabricantes.razon_social
FROM Productos
INNER JOIN Fabricantes
ON Productos.cod_fabricante = Fabricantes.cod_fabricante
WHERE Productos.cantidad_stock <
      Productos.punto_reposicion
ORDER BY Fabricantes.razon_social,
         Productos.descripcion;
         
SELECT Empleados.apellido,
       Datos_contratos.cuota
FROM Empleados
INNER JOIN Datos_contratos
ON Empleados.cod_empleado = Datos_contratos.cod_empleado
WHERE Datos_contratos.cuota < 50000
   OR Datos_contratos.cuota > 100000;
   
   
-- CREACION DE LA BASE DE DATOS
-- Ejecutar esta instruccion por separado, conectado a postgres.
-- Luego conectarse a preentrega_modulo4 antes de ejecutar el script.

-- CREATE DATABASE preentrega_modulo4;

-- CREAR TABLAS

BEGIN;

-- TABLA CLIENTES

CREATE TABLE clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- TABLA CATEGORIAS

CREATE TABLE categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL
);

-- TABLA PRODUCTOS

CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(10,2) NOT NULL CHECK (precio > 0),
    id_categoria INTEGER NOT NULL REFERENCES categorias(categoria_id)
);

-- TABLA VENTAS

CREATE TABLE ventas (
    venta_id SERIAL PRIMARY KEY,
    cliente_id INTEGER NOT NULL REFERENCES clientes(cliente_id),
    producto_id INTEGER NOT NULL REFERENCES productos(producto_id),
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    fecha DATE NOT NULL
);

COMMIT;


-- VALIDACIONES

SELECT * FROM clientes;
SELECT * FROM categorias;
SELECT * FROM productos;
SELECT * FROM ventas;



-- INSERCIÓN DE DATOS

BEGIN;

-- CATEGORIAS
INSERT INTO categorias (nombre_categoria)
VALUES
('Tecnologia'),
('Hogar'),
('Deportes');

-- CLIENTES
INSERT INTO clientes (nombre)
VALUES
('Facu'),
('Juan'),
('Lucas'),
('Thomas'),
('Dario');

-- PRODUCTOS
INSERT INTO productos (nombre, precio, id_categoria)
VALUES
('Notebook', 1200.00, 1),
('Mouse', 25.00, 1),
('Monitor', 300.00, 1),
('Licuadora', 80.00, 2),
('Sarten', 40.00, 2),
('Aspiradora', 150.00, 2),
('Pelota', 30.00, 3),
('Bicicleta', 500.00, 3),
('Mancuernas', 60.00, 3),
('Carpa', 200.00, 3);

-- VENTAS
INSERT INTO ventas (cliente_id, producto_id, cantidad, fecha)
VALUES
(1, 2, 2, '2024-03-01'),
(1, 1, 1, '2024-03-05'),
(1, 2, 1, '2024-04-10'),
(2, 4, 1, '2024-03-07'),
(2, 8, 1, '2024-04-02'),
(3, 7, 3, '2024-03-15'),
(3, 7, 2, '2024-04-20'),
(3, 10, 1, '2024-05-01'),
(4, 3, 2, '2024-05-03'),
(4, 5, 1, '2024-05-04');

COMMIT;


-- VALIDACIONES DE DATOS INSERTADOS

SELECT * FROM categorias;
SELECT * FROM clientes;

-- RENTABILIDAD POR CATEGORIA

-- Identificar las categorias con mayores ingresos por ventas.
-- Se calcula el total de unidades vendidas y el importe recaudado.

-- Se utiliza un umbral de $500 para identificar las categorias
-- con mayor relevancia comercial dentro de los datos analizados.

-- Se utiliza HAVING porque el filtro se aplica sobre
-- los ingresos totales calculados mediante SUM.

SELECT
    c.nombre_categoria,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio) AS ingreso_total
FROM ventas v
INNER JOIN productos p
    ON v.producto_id = p.producto_id
INNER JOIN categorias c
    ON p.id_categoria = c.categoria_id
GROUP BY c.nombre_categoria
HAVING SUM(v.cantidad * p.precio) > 500
ORDER BY ingreso_total DESC;

-- CLIENTES SIN COMPRAS

-- Identificar clientes registrados que nunca realizaron compras.
-- Esta informacion permite detectar oportunidades comerciales
-- y desarrollar acciones para incentivar la primera compra.

-- Se utiliza LEFT JOIN para conservar todos los cliente,
-- incluyendo aquellos que no tienen ventas registradas.

-- IS NULL permite identificar clientes sin compras.
-- COALESCE permite reemplazar los valores nulos por cero.

SELECT
    c.cliente_id,
    c.nombre,
    COALESCE(SUM(v.cantidad), 0) AS unidades_compradas,
    COALESCE(SUM(v.cantidad * p.precio), 0) AS importe_total
FROM clientes c
LEFT JOIN ventas v
    ON c.cliente_id = v.cliente_id
LEFT JOIN productos p
    ON v.producto_id = p.producto_id
WHERE v.venta_id IS NULL
GROUP BY c.cliente_id, c.nombre;

-- COMPRAS POR CLIENTE

-- Identificar el producto que cada cliente compro mas veces
-- y conocer la fecha de su ultima compra.

-- Esta informacion permite analizar preferencias de consumo
-- y generar acciones comerciales personalizadas.

-- Se utiliza una subconsulta correlacionada para identificar
-- el producto mas comprado por cada cliente.

-- COUNT permite contar las operaciones de compra.
-- MAX permite identificar la fecha de la ultima compra.

-- Ante un empate en la cantidad de compras,
-- se prioriza el producto comprado mas recientemente.
-- Si persiste el empate, se utiliza el menor ID de producto.

-- LIMIT 1 garantiza un unico producto por cliente.

SELECT
    c.nombre AS cliente,

    (
        SELECT p.nombre
        FROM ventas v2
        INNER JOIN productos p
            ON v2.producto_id = p.producto_id
        WHERE v2.cliente_id = c.cliente_id
        GROUP BY p.producto_id, p.nombre
        ORDER BY COUNT(*) DESC,
                 MAX(v2.fecha) DESC,
                 p.producto_id ASC
        LIMIT 1
    ) AS producto_mas_comprado,

    MAX(v.fecha) AS ultima_compra

FROM clientes c
INNER JOIN ventas v
    ON c.cliente_id = v.cliente_id
GROUP BY c.cliente_id, c.nombre
ORDER BY c.nombre;
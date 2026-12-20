# Pre-entrega Módulo 4 — SQL y PostgreSQL

## Descripción

Este proyecto consiste en la creación de una base de datos para un comercio minorista utilizando PostgreSQL.

El objetivo es practicar consultas SQL que permitan analizar ventas, identificar clientes sin compras y conocer los productos más comprados por cada cliente.

## Estructura de la base de datos

La base se llama `preentrega_modulo4` y contiene cuatro tablas:

- **clientes:** información de los clientes registrados.
- **categorias:** categorías de los productos.
- **productos:** productos disponibles, precios y categorías.
- **ventas:** operaciones realizadas, productos vendidos, cantidades y fechas.

Las tablas están relacionadas mediante claves primarias y foráneas.

## Consultas desarrolladas

**1. Rentabilidad por categoría**

Calcula las unidades vendidas y los ingresos totales por categoría, mostrando aquellas que superan un umbral de $500.

**2. Clientes sin compras**

Identifica clientes registrados que todavía no realizaron compras, utilizando `LEFT JOIN`, `IS NULL` y `COALESCE`.

**3. Top de compras por cliente**

Identifica el producto comprado más veces por cada cliente y la fecha de su última compra, utilizando una subconsulta correlacionada.

## Cómo ejecutar el proyecto

1. Tener instalados PostgreSQL y pgAdmin 4.
2. Abrir pgAdmin y conectarse al servidor de PostgreSQL.
3. Crear una base de datos llamada `preentrega_modulo4`.
4. Seleccionar esa base de datos y abrir **Query Tool**.
5. Abrir el archivo `pre-entrega-modulo4.sql`.
6. Ejecutar el script completo sobre la base vacía.
7. Revisar los resultados de las consultas al final del archivo.

**Importante:** el script está preparado para ejecutarse sobre una base vacía. Volver a ejecutarlo sin reiniciar las tablas puede generar errores o duplicar registros.

## Tecnologías utilizadas

- PostgreSQL
- SQL
- pgAdmin 4

## Contenido del repositorio

- `pre-entrega-modulo4.sql`: creación de tablas, inserción de datos y consultas SQL.
- `README.md`: descripción del proyecto e instrucciones de ejecución.

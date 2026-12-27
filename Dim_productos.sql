/*
========================================================
EJERCICIO 80 - DIMENSIÓN DE PRODUCTOS
Proyecto 05 - Dashboard ejecutivo comercial
========================================================

ENUNCIADO:
Crear una tabla de dimensión con la información
descriptiva y comercial de todos los productos.

REQUISITOS:
1. Obtener el código y nombre del producto.
2. Obtener la categoría y el proveedor.
3. Obtener las unidades disponibles en inventario.
4. Obtener el precio de compra y el precio recomendado.
5. Mantener una única fila por producto.
6. Incluir todos los productos.

OBJETIVO DE NEGOCIO:
Analizar ventas, inventario y rentabilidad estimada
por producto, categoría y proveedor.

EXPLICACIÓN TÉCNICA:
- productCode es la clave primaria de products.
- No se necesitan JOIN ni agregaciones.
- priceEach pertenece a la tabla de hechos porque
  puede variar entre diferentes operaciones de venta.
- buyPrice permitirá estimar el coste de las ventas.
- La relación con Fact_Ventas será de uno a muchos.

EVALUACIÓN: 9/10
========================================================
*/

USE classicmodels;

SELECT
    productCode,
    productName,
    productLine,
    productVendor,
    quantityInStock,
    buyPrice,
    MSRP
FROM products;
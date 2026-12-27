/*
========================================================
EJERCICIO 78 - CREACIÓN DE TABLA DE HECHOS DE VENTAS
Proyecto 05 - Dashboard ejecutivo comercial
========================================================

ENUNCIADO:
Preparar una consulta que permita analizar las ventas
de la empresa mediante un modelo en estrella en Power BI.

REQUISITOS:
1. Obtener el número y la fecha del pedido.
2. Identificar al cliente, vendedor y producto.
3. Obtener las unidades vendidas y el precio unitario.
4. Calcular los ingresos de cada línea de pedido.
5. Incluir únicamente pedidos con estado 'Shipped'.
6. Mantener una fila por producto dentro de cada pedido.
7. No utilizar funciones de agregación ni GROUP BY.

OBJETIVO DE NEGOCIO:
Permitir el análisis dinámico de ventas por cliente,
producto, vendedor y periodo.

EXPLICACIÓN TÉCNICA:
- INNER JOIN relaciona pedidos, detalles y clientes.
- El código del producto se obtiene de orderdetails,
  evitando una unión innecesaria con products.
- Los ingresos se calculan multiplicando el precio
  unitario por la cantidad vendida.
- Se conserva el máximo nivel de detalle disponible
  para realizar agregaciones posteriores en Power BI.

EVALUACIÓN: 9,5/10
========================================================
*/

USE classicmodels;

SELECT
    orders.orderNumber,
    orders.orderDate,
    orders.customerNumber,
    customers.salesRepEmployeeNumber,
    orderdetails.productCode,
    orderdetails.quantityOrdered,
    orderdetails.priceEach,
    (orderdetails.priceEach *
     orderdetails.quantityOrdered) AS ingresos
FROM orders
INNER JOIN orderdetails
    ON orders.orderNumber = orderdetails.orderNumber
INNER JOIN customers
    ON customers.customerNumber = orders.customerNumber
WHERE orders.status = 'Shipped';
/*
========================================================
VALIDACIÓN DE INDICADORES COMERCIALES
Proyecto 05 - Dashboard ejecutivo comercial
Base de datos: ClassicModels
========================================================

OBJETIVO:
Validar de manera independiente los indicadores
comerciales calculados en Power BI mediante consultas SQL.

REQUISITOS:
1. Calcular los ingresos totales.
2. Contabilizar los pedidos únicos.
3. Identificar el número de clientes compradores.
4. Calcular el total de unidades vendidas.
5. Calcular el importe promedio por pedido.
6. Incluir únicamente pedidos con estado 'Shipped'.

EXPLICACIÓN TÉCNICA:
- INNER JOIN relaciona los pedidos con sus detalles.
- SUM calcula los ingresos y las unidades vendidas.
- COUNT(DISTINCT) evita duplicar pedidos y clientes.
- La CTE permite reutilizar los indicadores calculados.
- ROUND redondea el ticket medio a dos decimales.

RESULTADOS DE VALIDACIÓN:
Ingresos totales:     8.865.094,64
Pedidos únicos:              303
Clientes compradores:         98
Unidades vendidas:        97.141
Ticket medio:          29.257,74

CONCLUSIÓN:
Los cinco indicadores coinciden con los valores
visualizados en el dashboard de Power BI, considerando
el redondeo aplicado en las tarjetas.

========================================================
*/

USE classicmodels;

WITH d1 AS (
    SELECT
        SUM(orderdetails.quantityOrdered *
            orderdetails.priceEach) AS ingresos_totales,
        COUNT(DISTINCT orderdetails.orderNumber) AS total_pedidos,
        COUNT(DISTINCT orders.customerNumber) AS total_clientes,
        SUM(orderdetails.quantityOrdered) AS unidades_vendidas
    FROM orderdetails
    INNER JOIN orders
        ON orderdetails.orderNumber = orders.orderNumber
    WHERE orders.status = 'Shipped'
)
SELECT
    d1.ingresos_totales,
    d1.total_pedidos,
    d1.total_clientes,
    d1.unidades_vendidas,
    ROUND(d1.ingresos_totales / d1.total_pedidos, 2)
        AS promedio_por_pedido
FROM d1;
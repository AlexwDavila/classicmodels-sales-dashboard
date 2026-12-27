/*
========================================================
EJERCICIO 79 - DIMENSIÓN DE CLIENTES
Proyecto 05 - Dashboard ejecutivo comercial
========================================================

ENUNCIADO:
Crear una tabla de dimensión con los datos descriptivos
de todos los clientes de la empresa.

REQUISITOS:
1. Obtener el identificador y nombre del cliente.
2. Obtener el país y la ciudad.
3. Obtener el límite de crédito.
4. Incluir clientes con y sin pedidos.
5. Mantener una única fila por cliente.

OBJETIVO DE NEGOCIO:
Permitir la clasificación y filtrado de las ventas
por cliente, país y ciudad.

EXPLICACIÓN TÉCNICA:
- customerNumber es la clave primaria de customers.
- No se necesitan JOIN, filtros ni agregaciones.
- En Power BI se establecerá una relación de uno
  a muchos entre Dim_Clientes y Fact_Ventas.
- La dimensión permitirá filtrar la tabla de hechos.

EVALUACIÓN: 10/10
========================================================
*/

USE classicmodels;

SELECT
    customerNumber,
    customerName,
    country,
    city,
    creditLimit
FROM customers;
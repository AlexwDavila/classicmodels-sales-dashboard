/*
========================================================
EJERCICIO 81 - DIMENSIÓN DE VENDEDORES
Proyecto 05 - Dashboard ejecutivo comercial
========================================================

ENUNCIADO:
Crear una tabla de dimensión con los datos descriptivos
de los representantes comerciales y sus oficinas.

REQUISITOS:
1. Obtener el identificador del empleado.
2. Concatenar nombre y apellido en una sola columna.
3. Obtener el cargo del empleado.
4. Obtener el código, ciudad y país de la oficina.
5. Incluir únicamente empleados con cargo 'Sales Rep'.
6. Mantener una única fila por vendedor.

OBJETIVO DE NEGOCIO:
Analizar el rendimiento comercial de los vendedores
y comparar las ventas por oficina, ciudad y país.

EXPLICACIÓN TÉCNICA:
- CONCAT permite unir el nombre y apellido.
- INNER JOIN relaciona employees con offices
  mediante officeCode.
- WHERE selecciona únicamente representantes comerciales.
- No se necesita DISTINCT porque cada empleado
  pertenece a una única oficina.
- employeeNumber será la clave de la dimensión.
- En Power BI se relacionará employeeNumber con
  salesRepEmployeeNumber de Fact_Ventas.

RESULTADO: 17 representantes comerciales.

EVALUACIÓN: 8,5/10
========================================================
*/

USE classicmodels;

SELECT
    employees.employeeNumber,
    CONCAT(employees.firstName, ' ',
           employees.lastName) AS vendedor,
    employees.jobTitle,
    offices.officeCode,
    offices.city,
    offices.country
FROM employees
INNER JOIN offices
    ON offices.officeCode = employees.officeCode
WHERE employees.jobTitle = 'Sales Rep';
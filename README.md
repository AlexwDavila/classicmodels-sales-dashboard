# Dashboard ejecutivo comercial | ClassicModels

Autor: Alexander Davila
Tipo de proyecto: Análisis de datos y Business Intelligence
Fecha: Diciembre de 2026

## 1. Descripción del proyecto

Proyecto de portafolio desarrollado sobre la base de datos
de ejemplo ClassicModels, dedicada a la comercialización
de modelos de vehículos a escala.

El objetivo es transformar datos transaccionales en
información comercial útil para la toma de decisiones.

## 2. Herramientas utilizadas

- MySQL
- SQL
- Power BI Desktop
- Power Query
- DAX

## 3. Metodología

- Extracción de datos mediante consultas SQL.
- Creación de una tabla de hechos de ventas.
- Construcción de cuatro tablas dimensionales.
- Implementación de un modelo en estrella.
- Creación de indicadores comerciales mediante DAX.
- Diseño de visualizaciones interactivas.
- Validación independiente de los indicadores mediante SQL.

## 4. Indicadores comerciales

| Indicador | Resultado |
|---|---:|
| Ingresos totales | 8.865.094,64 |
| Pedidos | 303 |
| Clientes compradores | 98 |
| Unidades vendidas | 97.141 |
| Ticket medio | 29.257,74 |

Se incluyen únicamente pedidos con estado Shipped.

## 5. Funcionalidades del dashboard

- Evolución mensual de ingresos.
- Análisis de ingresos por país.
- Análisis de ingresos por vendedor.
- Análisis de ingresos por categoría de producto.
- Filtros interactivos por año, país, categoría y vendedor.
- Botón para restablecer los filtros.

## 6. Principales conclusiones

- Estados Unidos representa aproximadamente el 34,2 %
  de los ingresos totales.
- Classic Cars es la categoría con mayores ingresos.
- Se observan importantes picos de ventas en noviembre
  de 2003 y 2004.
- Estos picos sugieren un comportamiento estacional,
  aunque sería necesario estudiar más periodos para
  confirmar sus causas.
- Los datos de 2005 corresponden a un periodo incompleto,
  por lo que no deben compararse directamente con años
  completos.

## 7. Validación de datos

Los cinco indicadores principales fueron contrastados
mediante una consulta SQL independiente utilizando
INNER JOIN, SUM, COUNT DISTINCT, CTE y ROUND.

Los resultados coinciden con los indicadores de Power BI,
considerando el redondeo de las visualizaciones.

## 8. Capturas del proyecto

### Dashboard general

![Dashboard general](Capturas/01_dashboard_general.jpg)

### Dashboard filtrado

![Dashboard filtrado](Capturas/02_dashboard_Filtrado.jpg)

### Modelo dimensional

![Modelo en estrella](Capturas/03_modelo_estrella.jpg)

### Validación SQL

![Validación SQL](Capturas/04_validacion_sql.jpg)

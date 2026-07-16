Markdown
# 🧨 Proyecto Día 1: Análisis de Datos de Retail con SQL (Oracle)

## 📌 Descripción del Proyecto
Este proyecto forma parte de la **Semana 1** de mi entrenamiento intensivo en TI. Consiste en el diseño, implementación y explotación de una base de datos de comercio electrónico utilizando **Oracle SQL**. El objetivo principal fue extraer métricas de negocio y KPIs mediante consultas avanzadas, filtros específicos y uniones de datos corporativos.

## 📊 Arquitectura de Datos
Se diseñó un modelo relacional sencillo pero potente compuesto por:
*   **TABLA CLIENTES:** Registra la segmentación comercial (`VIP`, `Regular`, `Nuevo`) y ubicación geográfica por país.
*   **TABLA PEDIDOS:** Registra el histórico de transacciones, estados financieros (`Entregado`, `Procesando`, `Cancelado`) y montos de compra.

## 🚀 Habilidades Técnicas Demostradas
*   **Filtros de Datos Avanzados:** Uso estratégico de cláusulas `SELECT`, `WHERE`, `ORDER BY` y operadores lógicos.
*   **Integración de Datos:** Uso de `INNER JOIN` para cruce transaccional y `LEFT JOIN` para la identificación de clientes inactivos o sin compras registradas.
*   **KPIs de Negocio:** Consultas analíticas para determinar el Ticket Máximo de Venta, pérdidas por cancelaciones y segmentación de clientes VIP.

## 🗂️ Archivos en este Repositorio
*   `script_dia1.sql`: Script completo que incluye la creación del esquema físico de tablas, inserción de datos de prueba y la ejecución paso a paso de las 20 consultas analíticas.


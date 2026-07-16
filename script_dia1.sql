-- 1. Creación de la tabla de Clientes
CREATE TABLE clientes (
    cliente_id INT PRIMARY KEY,
    nombre VARCHAR2(50),
    pais VARCHAR2(50),
    segmento VARCHAR2(20)
);

-- 2. Creación de la tabla de Pedidos
CREATE TABLE pedidos (
    pedido_id INT PRIMARY KEY,
    cliente_id INT,
    fecha_pedido DATE,
    monto_total NUMBER(10,2),
    estado VARCHAR2(20)
);

-- Inserción de registros de prueba
INSERT INTO clientes VALUES (1, 'Juan Perez', 'Mexico', 'VIP');
INSERT INTO clientes VALUES (2, 'Ana Gomez', 'Colombia', 'Regular');
INSERT INTO clientes VALUES (3, 'Carlos Smith', 'USA', 'VIP');
INSERT INTO clientes VALUES (4, 'Maria Rossi', 'Italia', 'Regular');
INSERT INTO clientes VALUES (5, 'Luis Silva', 'Brazil', 'Nuevo');

INSERT INTO pedidos VALUES (101, 1, TO_DATE('2026-07-01', 'YYYY-MM-DD'), 1500.00, 'Entregado');
INSERT INTO pedidos VALUES (102, 1, TO_DATE('2026-07-10', 'YYYY-MM-DD'), 750.50, 'Procesando');
INSERT INTO pedidos VALUES (103, 2, TO_DATE('2026-07-05', 'YYYY-MM-DD'), 320.00, 'Entregado');
INSERT INTO pedidos VALUES (104, 3, TO_DATE('2026-07-12', 'YYYY-MM-DD'), 4500.00, 'Entregado');
INSERT INTO pedidos VALUES (105, 4, TO_DATE('2026-07-14', 'YYYY-MM-DD'), 120.00, 'Cancelado');
-- Nota: El cliente 5 no tiene pedidos intencionalmente para evaluar los LEFT JOINs.


-- =====================================================================
-- SECCIÓN 1: SELECT, WHERE Y ORDER BY BÁSICO Y AVANZADO
-- =====================================================================

-- 1. Obtener todos los campos de todos los clientes registrados
SELECT * FROM clientes;

-- 2. Listar únicamente los nombres y países de la base de clientes
SELECT nombre, pais FROM clientes;

-- 3. Filtrar clientes que pertenezcan estrictamente al segmento 'VIP'
SELECT * FROM clientes WHERE segmento = 'VIP';

-- 4. Obtener todos los pedidos cuyo estado sea diferente a 'Cancelado'
SELECT * FROM pedidos WHERE estado <> 'Cancelado';

-- 5. Buscar pedidos de alto valor comercial con monto superior a 1000 USD
SELECT * FROM pedidos WHERE monto_total > 1000;

-- 6. Listar clientes ordenados alfabéticamente por su nombre de la A a la Z
SELECT * FROM clientes ORDER BY nombre ASC;

-- 7. Listar los pedidos ordenados de mayor a menor según el monto total invertido
SELECT * FROM pedidos ORDER BY monto_total DESC;

-- 8. Filtrar pedidos realizados en la primera quincena de julio de 2026
SELECT * FROM pedidos WHERE fecha_pedido BETWEEN TO_DATE('2026-07-01','YYYY-MM-DD') AND TO_DATE('2026-07-15','YYYY-MM-DD');

-- 9. Combinar filtros: Clientes VIP que además residan específicamente en 'Mexico'
SELECT * FROM clientes WHERE segmento = 'VIP' AND pais = 'Mexico';

-- 10. Combinar filtros: Pedidos con montos altos (>500) que estén aún 'Procesando'
SELECT * FROM pedidos WHERE monto_total > 500 AND estado = 'Procesando';


-- =====================================================================
-- SECCIÓN 2: INTEGRACIÓN DE DATOS UTILIZANDO INNER JOIN Y LEFT JOIN
-- =====================================================================

-- 11. INNER JOIN: Combinar pedidos con la información básica de sus respectivos clientes
SELECT p.pedido_id, c.nombre, p.monto_total 
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.cliente_id;

-- 12. INNER JOIN ordenado: Relación de transacciones ordenadas por la fecha más reciente
SELECT p.pedido_id, c.nombre, p.fecha_pedido 
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.cliente_id 
ORDER BY p.fecha_pedido DESC;

-- 13. INNER JOIN + WHERE: Buscar transacciones exclusivas de clientes del segmento 'VIP'
SELECT p.pedido_id, c.nombre, c.segmento, p.monto_total 
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.cliente_id 
WHERE c.segmento = 'VIP';

-- 14. LEFT JOIN: Identificar a TODOS los clientes y validar si tienen pedidos asociados o no (Detecta clientes inactivos)
SELECT c.nombre, p.pedido_id, p.monto_total 
FROM clientes c 
LEFT JOIN pedidos p ON c.cliente_id = p.cliente_id;

-- 15. LEFT JOIN + WHERE: Filtrar explícitamente para encontrar clientes registrados que nunca han comprado nada
SELECT c.nombre, c.pais 
FROM clientes c 
LEFT JOIN pedidos p ON c.cliente_id = p.cliente_id 
WHERE p.pedido_id IS NULL;

-- 16. INNER JOIN Complejo: Obtener transacciones entregadas de clientes en LATAM (Mexico o Colombia)
SELECT p.pedido_id, c.nombre, c.pais, p.estado 
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.cliente_id 
WHERE c.pais IN ('Mexico', 'Colombia') AND p.estado = 'Entregado';


-- =====================================================================
-- SECCIÓN 3: CÁLCULO DE KPIs DE NEGOCIO (Usando lógica del temario)
-- =====================================================================

-- 17. KPI 1: Pedido con el valor máximo registrado (Ticket máximo de venta)
SELECT pedido_id, monto_total AS kpi_ticket_maximo FROM pedidos WHERE monto_total = (SELECT MAX(monto_total) FROM pedidos);

-- 18. KPI 2: Pedido con el valor mínimo registrado sin contar cancelados
SELECT pedido_id, monto_total AS kpi_ticket_minimo FROM pedidos WHERE estado <> 'Cancelado' AND monto_total = (SELECT MIN(monto_total) FROM pedidos WHERE estado <> 'Cancelado');

-- 19. KPI de Retención: Encontrar pedidos realizados únicamente por clientes recurrentes (VIP) ordenados por relevancia económica
SELECT p.pedido_id, c.nombre, p.monto_total 
FROM pedidos p 
INNER JOIN clientes c ON p.cliente_id = c.cliente_id 
WHERE c.segmento = 'VIP' 
ORDER BY p.monto_total DESC;

-- 20. KPI de Pérdida Extrema: Identificar qué clientes generaron pedidos que terminaron en estado 'Cancelado'
SELECT c.nombre, p.pedido_id, p.monto_total 
FROM clientes c 
INNER JOIN pedidos p ON c.cliente_id = p.cliente_id 
WHERE p.estado = 'Cancelado';

-- 1. Crear la tabla de Ventas
CREATE TABLE ventas (
    id_venta NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    producto VARCHAR2(100),
    categoria VARCHAR2(50),
    cantidad NUMBER,
    precio_unitario NUMBER(10, 2),
    fecha_venta DATE DEFAULT SYSDATE
);

-- 2. Insertar datos de prueba
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Laptop Pro', 'Tecnología', 2, 1200.00, TO_DATE('2026-07-10', 'YYYY-MM-DD'));
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Teclado Mecánico', 'Tecnología', 5, 80.00, TO_DATE('2026-07-11', 'YYYY-MM-DD'));
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Monitor 4K', 'Tecnología', 1, 450.00, TO_DATE('2026-07-12', 'YYYY-MM-DD'));
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Silla Ergonómica', 'Mobiliario', 3, 250.00, TO_DATE('2026-07-13', 'YYYY-MM-DD'));
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Escritorio Elevable', 'Mobiliario', 1, 600.00, TO_DATE('2026-07-14', 'YYYY-MM-DD'));
INSERT INTO ventas (producto, categoria, cantidad, precio_unitario, fecha_venta) VALUES ('Mouse Inalámbrico', 'Tecnología', 10, 50.00, TO_DATE('2026-07-15', 'YYYY-MM-DD'));

-- 3. Confirmar cambios en Oracle (¡Súper importante!)
COMMIT;

SELECT * FROM ventas

--Aquí calculamos el ingreso total multiplicando cantidad por precio, agrupado por categoría:
SELECT
	categoria,
	SUM(cantidad) AS total_productos_vendidos,
	SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas
GROUP BY  categoria;


--Misma consulta que la anterior pero con un filtro
SELECT
	producto,
	categoria,
	SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas
GROUP BY producto, categoria 
HAVING SUM(cantidad * precio_unitario) > 700;


SELECT * FROM ventas

--Consulta que muestra el Precio promedio de los productos vendidos por cada categoría
SELECT 
	categoria
	--, SUM(CANTIDAD) AS ProductosVendidos
	--, SUM(CANTIDAD * PRECIO_UNITARIO) AS TotalVenta
	, (SUM(CANTIDAD * PRECIO_UNITARIO) / SUM(CANTIDAD) ) AS Precio_Promedio_Producto_Vendido
FROM ventas
GROUP BY CATEGORIA

SELECT * FROM ventas

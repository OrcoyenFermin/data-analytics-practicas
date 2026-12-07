USE Ventas_Tech_DB;

-- Consulta 1 — Resumen ejecutivo mensual

SELECT
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio,
    MONTH(fecha_venta) AS mes
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes ASC;

-- Consulta 2 - Ranking de productos

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC;

-- Consulta 3 - Clientes recurrentes

SELECT 
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- Consulta 4 - Productos por encima/por debajo del promedio

WITH facturacion_por_producto AS (
    SELECT 
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT 
    id_producto,
    total_facturado,
    CASE 
        WHEN total_facturado >= (
            SELECT AVG(total_facturado) 
            FROM facturacion_por_producto
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS rendimiento_respecto_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

-- Bloque de cierre

-- 1. El producto 1 concentra el 55,87% de la facturación total de marzo
-- 2. Todos los clientes registrados son recurrentes con 2 pedidos cada uno en el mes, pero los clientes 1 y 5 concentran el 73,56% del gasto total
-- 3. El producto 2 es el más vendido en cantidad, pero queda por debajo del promedio de facturacion
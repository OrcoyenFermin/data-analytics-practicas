USE Ventas_Tech_DB;

-- Consulta 1 - Vista base del proyecto (INNER JOIN)

SELECT 
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN productos p ON v.id_producto = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta ASC, v.id_venta ASC;

-- Hallazgo: Podemos ver todas las transacciones bien detalladas y se ve que la Laptop Pro 15 fue el producto que mas dinero movió

-- Consulta 2 - Clientes sin ventas (LEFT JOIN)

SELECT 
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

--Hallazgo: No hay clientes que se hayan registrado y no hayan realizado una compra

-- Consulta 3 - Productos sin ventas (LEFT JOIN)

SELECT 
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos p
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

--Hallazgo: Todos los productos fueron vendidos al menos una vez

-- Consulta 4 — Consolidado por canal (UNION ALL)

SELECT canal, SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, (cantidad * precio_unitario) AS total, 'Online' AS canal
    FROM ventas WHERE id_cliente IN (1, 3, 5)
    UNION ALL
    SELECT fecha_venta, (cantidad * precio_unitario) AS total, 'Presencial' AS canal
    FROM ventas WHERE id_cliente IN (2, 4)
) AS consolidado
GROUP BY canal;

--Hallazgo: Se vendio más del quintuple por el canal online que por el presencial


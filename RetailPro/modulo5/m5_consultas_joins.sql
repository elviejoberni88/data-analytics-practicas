/* ==========================================
Pre-entrega 5 — Consultas con JOINs
Base: Ventas_Tech_DB
Autor: Cristian Berlingieri
Fecha: 2026-11-17
========================================== */
USE Ventas_Tech_DB;

/* Consulta 1 — Vista base del proyecto (INNER JOIN)
Acá junto las ventas con el cliente, el producto y la categoría para tener todo en una sola fila.
La idea es que esto sea la base del dashboard de Power BI. */
SELECT VTAS.fecha_venta,
       VTAS.id_cliente,
       CLI.nombre,
       CLI.ciudad,
       PROD.nombre_producto,
       CAT.nombre_categoria,
       VTAS.cantidad,
       VTAS.precio_unitario,
       VTAS.precio_unitario * VTAS.cantidad AS total
FROM   ventas AS VTAS
       INNER JOIN
       productos AS PROD
       ON VTAS.id_producto = PROD.id_producto
       INNER JOIN
       clientes AS CLI
       ON CLI.id_cliente = VTAS.id_cliente
       INNER JOIN
       categorias AS CAT
       ON CAT.id_categoria = PROD.id_categoria;

-- Hallazgos: 
-- 10 ventas por $6.444,00.
-- Computación se lleva el 76,8% de la facturación y Buenos Aires el 41,0%.
/* Consulta 2 — Clientes sin ventas (LEFT JOIN)
Busco los clientes que están registrados pero que nunca compraron, para que CRM los pueda contactar. */
SELECT CLI.nombre,
       CLI.email,
       CLI.fecha_registro,
       VTAS.id_venta
FROM   clientes AS CLI
       LEFT OUTER JOIN
       ventas AS VTAS
       ON CLI.id_cliente = VTAS.id_cliente
WHERE  VTAS.id_venta IS NULL;

-- Hallazgo: 0 de 5 clientes nunca compraron; por ahora CRM no tiene casos para contactar.
/* Consulta 3 — Productos sin ventas (LEFT JOIN)
Busco los productos del catálogo que no tienen ninguna venta, para que el área de producto sepa qué no se mueve. */
SELECT PROD.nombre_producto,
       PROD.precio,
       CAT.nombre_categoria
FROM   productos AS PROD
       LEFT OUTER JOIN
       ventas AS VTAS
       ON PROD.id_producto = VTAS.id_producto
       LEFT OUTER JOIN
       categorias AS CAT
       ON PROD.id_categoria = CAT.id_categoria
WHERE  VTAS.id_venta IS NULL;

-- Hallazgo: 0 de 6 productos sin movimiento; el área de producto no tiene casos para revisar.
/* Consulta 4 — Consolidado por canal (UNION ALL)
Separo las ventas en dos semanas, le pongo una etiqueta a cada una y después sumo cuánto vendió cada semana. */
SELECT   canal,
         SUM(total) AS total_canal
FROM     (SELECT fecha_venta,
                 cantidad * precio_unitario AS total,
                 'Semana 1' AS canal
          FROM   ventas
          WHERE  fecha_venta BETWEEN '2024-03-05' AND '2024-03-10'
          UNION ALL
          SELECT fecha_venta,
                 cantidad * precio_unitario AS total,
                 'Semana 2' AS canal
          FROM   ventas
          WHERE  fecha_venta BETWEEN '2024-03-11' AND '2024-03-15') AS consolidado
GROUP BY canal;


-- Hallazgo: la Semana 1 vendió $3.620,00 (56,2%) y la Semana 2 $2.824,00 (43,8%).
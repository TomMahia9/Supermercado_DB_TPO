/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRUEBA INTEGRAL DE CONSISTENCIA DE DATOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- ============================================================
-- 1. VERIFICAR TOTALES DE VENTAS
-- ============================================================

SELECT
    v.id_venta AS ID_Venta,

    dbo.fn_Total_Venta(v.id_venta)
        AS Total_Funcion,

    COALESCE(
        SUM(dv.cantidad * dv.precio_unitario), 0
    ) AS Total_Calculado,

    CASE
        WHEN dbo.fn_Total_Venta(v.id_venta) =
             COALESCE(SUM(dv.cantidad * dv.precio_unitario), 0)
        THEN 'CORRECTO'
        ELSE 'ERROR'
    END AS Resultado

FROM dbo.Venta AS v
LEFT JOIN dbo.Detalle_Venta AS dv
    ON v.id_venta = dv.id_venta

GROUP BY v.id_venta
ORDER BY v.id_venta;
GO


-- ============================================================
-- 2. VERIFICAR STOCK TOTAL DE PRODUCTOS
-- ============================================================

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,

    dbo.fn_Stock_Total(p.id_producto)
        AS Stock_Funcion,

    COALESCE(SUM(ss.cantidad), 0)
        AS Stock_Calculado,

    CASE
        WHEN dbo.fn_Stock_Total(p.id_producto) =
             COALESCE(SUM(ss.cantidad), 0)
        THEN 'CORRECTO'
        ELSE 'ERROR'
    END AS Resultado

FROM dbo.Producto AS p
LEFT JOIN dbo.Stock_Sucursal AS ss
    ON p.id_producto = ss.id_producto

GROUP BY
    p.id_producto,
    p.nombre

ORDER BY p.id_producto;
GO
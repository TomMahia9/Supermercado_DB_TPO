/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: PRODUCTOS CON VENTAS SUPERIORES AL PROMEDIO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    p.id_producto AS ID_Producto,
    p.nombre AS Producto,
    SUM(dv.cantidad) AS Unidades_Vendidas
FROM dbo.Producto AS p
INNER JOIN dbo.Detalle_Venta AS dv
    ON p.id_producto = dv.id_producto
GROUP BY
    p.id_producto,
    p.nombre
HAVING
    SUM(dv.cantidad) > (
        SELECT AVG(Total_Unidades * 1.0)
        FROM (
            SELECT
                SUM(cantidad) AS Total_Unidades
            FROM dbo.Detalle_Venta
            GROUP BY id_producto
        ) AS Ventas_Por_Producto
    )
ORDER BY
    Unidades_Vendidas DESC,
    p.nombre ASC;
GO
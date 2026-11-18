/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CLIENTES QUE REALIZARON COMPRAS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    c.id_cliente AS ID_Cliente,
    c.nombre AS Nombre,
    c.apellido AS Apellido
FROM dbo.Cliente AS c
WHERE c.id_cliente IN (
    SELECT v.id_cliente
    FROM dbo.Venta AS v
)
ORDER BY
    c.apellido ASC,
    c.nombre ASC;
GO
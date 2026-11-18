/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: FUNCION PARA OBTENER VENTAS DE UN CLIENTE
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER FUNCTION dbo.fn_Ventas_Cliente
(
    @id_cliente INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        v.id_venta AS ID_Venta,
        v.fecha AS Fecha,
        c.nombre AS Nombre_Cliente,
        c.apellido AS Apellido_Cliente,
        dbo.fn_Total_Venta(v.id_venta) AS Total_Venta
    FROM dbo.Venta AS v
    INNER JOIN dbo.Cliente AS c
        ON v.id_cliente = c.id_cliente
    WHERE v.id_cliente = @id_cliente
);
GO
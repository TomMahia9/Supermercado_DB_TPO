/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: TRIGGER PARA AUMENTAR STOCK POR COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE OR ALTER TRIGGER dbo.trg_Aumentar_Stock_Compra
ON dbo.Detalle_Compra
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Agrupar cantidades compradas por sucursal y producto
    SELECT
        c.id_sucursal,
        i.id_producto,
        SUM(i.cantidad) AS Cantidad_Comprada
    INTO #Compras
    FROM inserted AS i
    INNER JOIN dbo.Compra AS c
        ON i.id_compra = c.id_compra
    GROUP BY
        c.id_sucursal,
        i.id_producto;

    -- Actualizar stock existente
    UPDATE ss
    SET ss.cantidad = ss.cantidad + cp.Cantidad_Comprada
    FROM dbo.Stock_Sucursal AS ss
    INNER JOIN #Compras AS cp
        ON ss.id_sucursal = cp.id_sucursal
        AND ss.id_producto = cp.id_producto;

    -- Crear registros de stock que todavía no existen
    INSERT INTO dbo.Stock_Sucursal (
        id_sucursal,
        id_producto,
        cantidad
    )
    SELECT
        cp.id_sucursal,
        cp.id_producto,
        cp.Cantidad_Comprada
    FROM #Compras AS cp
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.Stock_Sucursal AS ss
        WHERE ss.id_sucursal = cp.id_sucursal
          AND ss.id_producto = cp.id_producto
    );
END;
GO
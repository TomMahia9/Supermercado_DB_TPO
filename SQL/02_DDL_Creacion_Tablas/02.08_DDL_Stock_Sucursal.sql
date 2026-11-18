/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA STOCK_SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Stock_Sucursal (
    id_sucursal INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,

    CONSTRAINT PK_StockSucursal
        PRIMARY KEY (id_sucursal, id_producto),

    CONSTRAINT FK_StockSucursal_Sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES dbo.Sucursal(id_sucursal),

    CONSTRAINT FK_StockSucursal_Producto
        FOREIGN KEY (id_producto)
        REFERENCES dbo.Producto(id_producto),

    CONSTRAINT CK_StockSucursal_Cantidad
        CHECK (cantidad >= 0)
);
GO

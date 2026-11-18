/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA DETALLE_COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Detalle_Compra (
    id_compra INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,

    CONSTRAINT PK_DetalleCompra
        PRIMARY KEY (id_compra, id_producto),

    CONSTRAINT FK_DetalleCompra_Compra
        FOREIGN KEY (id_compra)
        REFERENCES dbo.Compra(id_compra),

    CONSTRAINT FK_DetalleCompra_Producto
        FOREIGN KEY (id_producto)
        REFERENCES dbo.Producto(id_producto),

    CONSTRAINT CK_DetalleCompra_Cantidad
        CHECK (cantidad > 0),

    CONSTRAINT CK_DetalleCompra_Precio
        CHECK (precio_unitario > 0)
);
GO

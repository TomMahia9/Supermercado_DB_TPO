/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA COMPRA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Compra (
    id_compra INT IDENTITY(1,1) NOT NULL,
    fecha DATETIME2 NOT NULL,
    id_proveedor INT NOT NULL,
    id_sucursal INT NOT NULL,

    CONSTRAINT PK_Compra
        PRIMARY KEY (id_compra),

    CONSTRAINT FK_Compra_Proveedor
        FOREIGN KEY (id_proveedor)
        REFERENCES dbo.Proveedor(id_proveedor),

    CONSTRAINT FK_Compra_Sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES dbo.Sucursal(id_sucursal)
);
GO

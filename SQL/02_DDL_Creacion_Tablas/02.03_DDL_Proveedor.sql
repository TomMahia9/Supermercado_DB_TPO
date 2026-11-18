/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA PROVEEDOR
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Proveedor (
    id_proveedor INT IDENTITY(1,1) NOT NULL,
    razon_social VARCHAR(150) NOT NULL,
    cuit VARCHAR(20) NOT NULL,
    telefono VARCHAR(30) NULL,
    email VARCHAR(150) NULL,
    direccion VARCHAR(200) NULL,

    CONSTRAINT PK_Proveedor
        PRIMARY KEY (id_proveedor),

    CONSTRAINT UQ_Proveedor_CUIT
        UNIQUE (cuit)
);
GO

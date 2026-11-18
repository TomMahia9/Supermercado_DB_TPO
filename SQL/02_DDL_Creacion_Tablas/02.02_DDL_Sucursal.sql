/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA SUCURSAL
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Sucursal (
    id_sucursal INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono VARCHAR(30) NULL,

    CONSTRAINT PK_Sucursal
        PRIMARY KEY (id_sucursal)
);
GO

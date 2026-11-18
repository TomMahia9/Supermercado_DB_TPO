
/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE LA TABLA CATEGORIA
   ============================================================ */

USE Supermercado_DB_TPO;
GO

CREATE TABLE dbo.Categoria (
    id_categoria INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NULL,

    CONSTRAINT PK_Categoria
        PRIMARY KEY (id_categoria),

    CONSTRAINT UQ_Categoria_Nombre
        UNIQUE (nombre)
);
GO

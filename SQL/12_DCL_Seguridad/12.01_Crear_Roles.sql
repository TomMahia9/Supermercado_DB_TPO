/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE ROLES DE SEGURIDAD
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- Rol administrador
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'rol_administrador'
      AND type = 'R'
)
BEGIN
    CREATE ROLE rol_administrador;
END;
GO

-- Rol vendedor
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'rol_vendedor'
      AND type = 'R'
)
BEGIN
    CREATE ROLE rol_vendedor;
END;
GO

-- Rol auditor
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'rol_auditor'
      AND type = 'R'
)
BEGIN
    CREATE ROLE rol_auditor;
END;
GO
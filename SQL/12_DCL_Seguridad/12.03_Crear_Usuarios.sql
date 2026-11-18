/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: CREACION DE USUARIOS Y ASIGNACION DE ROLES
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- ============================================================
-- 1. USUARIO ADMINISTRADOR
-- ============================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'usuario_administrador'
      AND type = 'S'
)
BEGIN
    CREATE USER usuario_administrador WITHOUT LOGIN;
END;
GO

ALTER ROLE rol_administrador
ADD MEMBER usuario_administrador;
GO


-- ============================================================
-- 2. USUARIO VENDEDOR
-- ============================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'usuario_vendedor'
      AND type = 'S'
)
BEGIN
    CREATE USER usuario_vendedor WITHOUT LOGIN;
END;
GO

ALTER ROLE rol_vendedor
ADD MEMBER usuario_vendedor;
GO


-- ============================================================
-- 3. USUARIO AUDITOR
-- ============================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'usuario_auditor'
      AND type = 'S'
)
BEGIN
    CREATE USER usuario_auditor WITHOUT LOGIN;
END;
GO
ALTER ROLE rol_auditor
ADD MEMBER usuario_auditor;
GO
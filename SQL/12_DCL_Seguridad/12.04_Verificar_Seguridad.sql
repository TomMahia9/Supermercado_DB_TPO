/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: VERIFICACION DE PERMISOS POR USUARIO
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- ============================================================
-- 1. VERIFICAR USUARIO ADMINISTRADOR
-- ============================================================

EXECUTE AS USER = 'usuario_administrador';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'SELECT')
        AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'INSERT')
        AS Puede_Insertar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'UPDATE')
        AS Puede_Actualizar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'DELETE')
        AS Puede_Eliminar;

REVERT;
GO

-- ============================================================
-- 2. VERIFICAR USUARIO VENDEDOR
-- ============================================================

EXECUTE AS USER = 'usuario_vendedor';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'SELECT')
        AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'UPDATE')
        AS Puede_Actualizar,
    HAS_PERMS_BY_NAME('dbo.sp_Registrar_Venta', 'OBJECT', 'EXECUTE')
        AS Puede_Registrar_Venta;

REVERT;
GO

-- ============================================================
-- 3. VERIFICAR USUARIO AUDITOR
-- ============================================================

EXECUTE AS USER = 'usuario_auditor';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'SELECT')
        AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'INSERT')
        AS Puede_Insertar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'UPDATE')
        AS Puede_Actualizar,
    HAS_PERMS_BY_NAME('dbo.Producto', 'OBJECT', 'DELETE')
        AS Puede_Eliminar;

REVERT;
GO
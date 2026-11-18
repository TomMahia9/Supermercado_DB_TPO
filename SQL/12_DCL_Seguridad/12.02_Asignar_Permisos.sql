/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: ASIGNACION DE PERMISOS A ROLES
   ============================================================ */

USE Supermercado_DB_TPO;
GO

-- ============================================================
-- 1. ADMINISTRADOR
-- ============================================================

-- Permisos sobre todas las tablas del esquema dbo
GRANT SELECT, INSERT, UPDATE, DELETE
ON SCHEMA::dbo
TO rol_administrador;
GO

-- Ejecutar procedimientos y funciones
GRANT EXECUTE
ON SCHEMA::dbo
TO rol_administrador;
GO


-- ============================================================
-- 2. VENDEDOR
-- ============================================================

-- Consultar productos
GRANT SELECT
ON dbo.Producto
TO rol_vendedor;
GO

-- Consultar clientes
GRANT SELECT
ON dbo.Cliente
TO rol_vendedor;
GO

-- Consultar stock por sucursal
GRANT SELECT
ON dbo.Stock_Sucursal
TO rol_vendedor;
GO

-- Registrar ventas mediante procedimiento almacenado
GRANT EXECUTE
ON dbo.sp_Registrar_Venta
TO rol_vendedor;
GO


-- ============================================================
-- 3. AUDITOR
-- ============================================================

-- Consultar todas las tablas del esquema dbo
GRANT SELECT
ON SCHEMA::dbo
TO rol_auditor;
GO
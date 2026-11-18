/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE USUARIOS Y ROLES
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    u.name AS Usuario,
    r.name AS Rol_Asignado,
    u.type_desc AS Tipo_Usuario
FROM sys.database_role_members AS drm
INNER JOIN sys.database_principals AS r
    ON drm.role_principal_id = r.principal_id
INNER JOIN sys.database_principals AS u
    ON drm.member_principal_id = u.principal_id
WHERE u.name IN (
    'usuario_administrador',
    'usuario_vendedor',
    'usuario_auditor'
)
ORDER BY u.name;
GO
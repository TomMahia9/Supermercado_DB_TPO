/* ============================================================
   PROYECTO: SUPERMERCADO_DB_TPO
   DESCRIPCION: COMPROBACION DE PERMISOS ASIGNADOS
   ============================================================ */

USE Supermercado_DB_TPO;
GO

SELECT
    dp.name AS Rol,
    perm.state_desc AS Estado,
    perm.permission_name AS Permiso,
    perm.class_desc AS Tipo_Objeto,
    CASE
        WHEN perm.class = 1
            THEN OBJECT_NAME(perm.major_id)
        WHEN perm.class = 3
            THEN SCHEMA_NAME(perm.major_id)
        ELSE NULL
    END AS Objeto
FROM sys.database_permissions AS perm
INNER JOIN sys.database_principals AS dp
    ON perm.grantee_principal_id = dp.principal_id
WHERE dp.name IN (
    'rol_administrador',
    'rol_vendedor',
    'rol_auditor'
)
ORDER BY
    dp.name,
    perm.permission_name,
    Objeto;
GO
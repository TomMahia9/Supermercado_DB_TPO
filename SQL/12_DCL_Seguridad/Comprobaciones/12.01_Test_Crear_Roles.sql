USE Supermercado_DB_TPO;
GO

SELECT
    name AS Nombre_Rol,
    type_desc AS Tipo
FROM sys.database_principals
WHERE name IN (
    'rol_administrador',
    'rol_vendedor',
    'rol_auditor'
)
ORDER BY name;
GO
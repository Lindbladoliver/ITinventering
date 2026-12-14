USE ITinventering;
GO

SELECT
fk.name AS Relationsnamn,
OBJECT_NAME(fk.parent_object_id) AS FranTabell,
OBJECT_NAME(fk.referenced_object_id) AS TillTabell
FROM sys.foreign_keys fk
ORDER BY FranTabell;
USE ITinventering;
GO

SELECT 'Anvandare' AS Tabell, COUNT(*) AS Antal FROM dbo.Anvandare
UNION ALL
SELECT 'Operativsystem', COUNT(*) FROM dbo.Operativsystem
UNION ALL
SELECT 'Datorer', COUNT(*) FROM dbo.Datorer
UNION ALL
SELECT 'Hardvara', COUNT(*) FROM dbo.Hardvara;
USE ITinventering;
GO

DELETE FROM dbo.Datorer
WHERE Datornamn = N'PC-DELETE-TEST';

SELECT *
FROM dbo.Datorer
ORDER BY DatorID;
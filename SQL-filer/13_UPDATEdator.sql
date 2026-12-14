USE ITinventering;
GO
UPDATE dbo.Datorer
SET Serienummer = N'SN-SU-NEW-1004'
WHERE Datornamn = N'PC-SUPPORT-01';

SELECT Datornamn, Serienummer
FROM dbo.Datorer
WHERE Datornamn = N'PC-SUPPORT-01';

USE ITinventering;
GO

INSERT INTO dbo.Datorer
(Datornamn, Serienummer, AnvandarID, OSID)
VALUES
(
N'PC-SUPPORT-01',
N'SN-SU-1004',
(SELECT AnvandarID
FROM dbo.Anvandare
WHERE Namn = N'Lisa Karlsson'),
(SELECT OSID
FROM dbo.Operativsystem
WHERE Namn = N'Windows 11 Pro'
AND Version = N'24H2')
);
SELECT *
FROM dbo.Datorer;
USE ITinventering;
GO

INSERT INTO dbo.Datorer
(Datornamn, Serienummer, AnvandarID, OSID)
SELECT
N'PC-SUPPORT-02',
N'SN-SU-1005',
A.AnvandarID,
O.OSID
FROM dbo.Anvandare A
CROSS JOIN dbo.Operativsystem O
WHERE A.Namn = N'Lia Karlsson'
AND O.Namn = N'Windows 11 Pro'
AND O.Version = N'24H2';
SELECT *
FROM dbo.Datorer
ORDER BY DatorID;
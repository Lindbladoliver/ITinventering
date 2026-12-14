USE ITinventering;
GO
INSERT INTO dbo.Datorer
(Datornamn, Serienummer, AnvandarID, OSID)
VALUES
(N'PC-DELETE-TEST', N'SN-DELETE-001', 5, 1);
SELECT *
FROM dbo.Datorer
WHERE Datornamn = N'PC-DELETE-TEST';
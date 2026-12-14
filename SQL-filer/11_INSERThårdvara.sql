USE ITinventering;
GO
INSERT INTO dbo.Hardvara
(DatorID, Komponent, Tillverkare, Modell)
SELECT
D.DatorID,
H.Komponent,
H.Tillverkare,
H.Modell
FROM dbo.Datorer D
CROSS JOIN
(
SELECT N'Processor' AS Komponent, N'Intel' AS Tillverkare, N'Core i5-14500' AS Modell
UNION ALL
SELECT N'RAM', N'Kingston', N'32 GB DDR5'
UNION ALL
SELECT N'SSD', N'Samsung', N'1 TB'
) H
WHERE D.Datornamn = N'PC-SUPPORT-02';

SELECT *
FROM dbo.Hardvara
WHERE DatorID = 5;
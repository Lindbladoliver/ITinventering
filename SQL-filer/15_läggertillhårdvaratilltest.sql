USE ITinventering;
GO
INSERT INTO dbo.Hardvara
(DatorID, Komponent, Tillverkare, Modell)
VALUES
(6, N'RAM', N'Testtillverkare', N'8 GB DDR4');
SELECT *
FROM dbo.Hardvara
WHERE DatorID = 6;
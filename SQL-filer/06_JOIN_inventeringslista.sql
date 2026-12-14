USE ITinventering;
GO

SELECT
D.Datornamn,
D.Serienummer,
A.Namn AS Anvandare,
A.Avdelning,
O.Namn AS Operativsystem,
O.Version,
H.Komponent,
H.Tillverkare,
H.Modell

FROM dbo.Datorer D
INNER JOIN dbo.Anvandare A
ON D.AnvandarID = A.AnvandarID
INNER JOIN dbo.Operativsystem O
ON D.OSID = O.OSID
INNER JOIN dbo.Hardvara H
ON D.DatorID = H.DatorID
ORDER BY D.Datornamn, H.Komponent;
SELECT
    d.Datornamn,
    a.Namn AS Anvandare,
    a.Avdelning,
    o.Namn AS Operativsystem,
    o.Version,
    h.Komponent,
    h.Tillverkare,
    h.Modell
FROM dbo.Datorer d
INNER JOIN dbo.Anvandare a
    ON d.AnvandarID = a.AnvandarID
INNER JOIN dbo.Operativsystem o
    ON d.OSID = o.OSID
INNER JOIN dbo.Hardvara h
    ON d.DatorID = h.DatorID
ORDER BY d.Datornamn;

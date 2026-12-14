USE ITinventering;
GO

UPDATE dbo.Anvandare
SET Avdelning = N'IT'
WHERE NAMN = N'Lisa Karlsson';

SELECT *
FROM dbo.Anvandare
WHERE Namn = N'Lisa Karlsson';
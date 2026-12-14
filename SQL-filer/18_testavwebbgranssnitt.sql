USE ITinventering;

UPDATE dbo.Anvandare
SET Avdelning = N'Support'
WHERE AnvandarID = 4;

SELECT *
FROM dbo.Anvandare
WHERE AnvandarID = 4;
# ITinventering
Examensarbete inom SQL och databashantering - Technical Operations Specialist, EC Utbildning
Arbetet är utvecklat med SQL Server 2025 Express, installationsskriptet är genererat med hjälp av "Generate Scripts" i SSMS.
Skriptet innehåller databasstrukturen, relationerna och testdatan.

För att installera det så behöver man öppna InstallationITinventering.sql i SSMS, anpassa filsökvägarna för ".mdf" och ".ldf" filerna så att det motsvarar den egna SQL server-installationen.
För att kontrollera filsökvägarna så högerklickar man på servern i "Object explorer", man väljer "Properties", sen "Database Settings" sen under "Database default locations" finns sökvägarna för "Data" och "Log".
Man kan inte ha en databas som heter "ITinventering" redan då skriptet kommer skapa en databas med det namnet.
Efter dom stegen så kör man skriptet genom att klicka på "Execute" och sen uppdatera "Databases" i Object Explorer.

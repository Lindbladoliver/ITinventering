
USE ITinventering;
GO

CREATE TABLE Anvandare (
    AnvandarID INT IDENTITY(1,1) PRIMARY KEY,
    Namn NVARCHAR(100) NOT NULL,
    Avdelning NVARCHAR(100)
);
CREATE TABLE Operativsystem (
    OSID INT IDENTITY(1,1) PRIMARY KEY,
    Namn NVARCHAR(100) NOT NULL,
    Version NVARCHAR(50) NOT NULL
);
CREATE TABLE Datorer (
    DatorID INT IDENTITY(1,1) PRIMARY KEY,
    Datornamn NVARCHAR(100) NOT NULL,
    Serienummer NVARCHAR(100) NOT NULL,
    AnvandarID INT,
    OSID INT,
    FOREIGN KEY (AnvandarID)
        REFERENCES Anvandare(AnvandarID),
    FOREIGN KEY (OSID)
        REFERENCES Operativsystem(OSID)
);
CREATE TABLE Hardvara (
    HardvaraID INT IDENTITY(1,1) PRIMARY KEY,
    DatorID INT NOT NULL,
    Komponent NVARCHAR(100) NOT NULL,
    Tillverkare NVARCHAR(100),
    Modell NVARCHAR(100),
    FOREIGN KEY (DatorID)
        REFERENCES Datorer(DatorID)
);
GO
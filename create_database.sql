-- ========================================
-- SKRYPT TWORZENIA BAZY DANYCH - KURS T-SQL
-- ========================================

-- Tworzenie bazy danych
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'KursTSQL')
BEGIN
    CREATE DATABASE KursTSQL;
END
GO

USE KursTSQL;
GO

-- ========================================
-- USUWANIE TABEL W ODPOWIEDNIEJ KOLEJNOŚCI (od dziecka do rodzica)
-- ========================================

-- Najpierw usuwamy tabele zależne (child tables)
IF OBJECT_ID('Produkty_Dostawcy', 'U') IS NOT NULL
    DROP TABLE Produkty_Dostawcy;

IF OBJECT_ID('SzczegółyZamowienia', 'U') IS NOT NULL
    DROP TABLE SzczegółyZamowienia;

IF OBJECT_ID('Zamowienia', 'U') IS NOT NULL
    DROP TABLE Zamowienia;

IF OBJECT_ID('Produkty', 'U') IS NOT NULL
    DROP TABLE Produkty;

-- Następnie tabele nadrzędne (parent tables)
IF OBJECT_ID('Klienci', 'U') IS NOT NULL
    DROP TABLE Klienci;

IF OBJECT_ID('Kategorie', 'U') IS NOT NULL
    DROP TABLE Kategorie;

IF OBJECT_ID('Dostawcy', 'U') IS NOT NULL
    DROP TABLE Dostawcy;

-- ========================================
-- TWORZENIE TABEL W ODPOWIEDNIEJ KOLEJNOŚCI (od rodzica do dziecka)
-- ========================================

-- Najpierw tabele nadrzędne (parent tables)
CREATE TABLE Kategorie (
    KategoriaID INT IDENTITY(1,1) PRIMARY KEY,
    NazwaKategorii NVARCHAR(50) NOT NULL,
    Opis NVARCHAR(255),
    DataUtworzenia DATETIME2 DEFAULT SYSDATETIME()
);

CREATE TABLE Klienci (
    KlientID INT IDENTITY(1,1) PRIMARY KEY,
    Imie NVARCHAR(50) NOT NULL,
    Nazwisko NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Telefon NVARCHAR(20),
    DataUrodzenia DATE,
    Ulica NVARCHAR(100),
    Miasto NVARCHAR(50),
    KodPocztowy NVARCHAR(10),
    Wojewodztwo NVARCHAR(50),
    DataRejestracji DATETIME2 DEFAULT SYSDATETIME(),
    Status CHAR(1) DEFAULT 'A', -- A=Aktywny, N=Nieaktywny
    Uwagi NVARCHAR(500)
);

CREATE TABLE Dostawcy (
    DostawcaID INT IDENTITY(1,1) PRIMARY KEY,
    NazwaFirmy NVARCHAR(100) NOT NULL,
    KontaktOsoba NVARCHAR(100),
    Email NVARCHAR(100),
    Telefon NVARCHAR(20),
    Adres NVARCHAR(200),
    Miasto NVARCHAR(50),
    KrajID NVARCHAR(3) DEFAULT 'PL',
    DataWspółpracy DATE DEFAULT GETDATE(),
    CzyAktywny BIT DEFAULT 1
);

-- Następnie tabele zależne (child tables)
CREATE TABLE Produkty (
    ProduktID INT IDENTITY(1,1) PRIMARY KEY,
    Nazwa NVARCHAR(100) NOT NULL,
    KodProduktu NVARCHAR(20) UNIQUE NOT NULL,
    KategoriaID INT,
    Cena DECIMAL(10,2) NOT NULL,
    StanMagazynowy INT DEFAULT 0,
    MinimalnyStanMagazynowy INT DEFAULT 5,
    MaxymalnyStanMagazynowy INT DEFAULT 100,
    Opis NVARCHAR(500),
    DataDodania DATETIME2 DEFAULT SYSDATETIME(),
    TerminWaznosci DATE,
    CzyAktywny BIT DEFAULT 1,
    FOREIGN KEY (KategoriaID) REFERENCES Kategorie(KategoriaID)
);

CREATE TABLE Zamowienia (
    ZamowienieID INT IDENTITY(1,1) PRIMARY KEY,
    KlientID INT NOT NULL,
    DataZamowienia DATETIME2 DEFAULT SYSDATETIME(),
    DataRealizacji DATETIME2,
    Status NVARCHAR(20) DEFAULT 'Nowe',
    WartoscZamowienia DECIMAL(12,2),
    Uwagi NVARCHAR(500),
    AdresDostawy NVARCHAR(200),
    SposobPlatnosci NVARCHAR(50),
    FOREIGN KEY (KlientID) REFERENCES Klienci(KlientID)
);

CREATE TABLE SzczegółyZamowienia (
    SzczegolyID INT IDENTITY(1,1) PRIMARY KEY,
    ZamowienieID INT NOT NULL,
    ProduktID INT NOT NULL,
    Ilosc INT NOT NULL,
    CenaJednostkowa DECIMAL(10,2) NOT NULL,
    Rabat DECIMAL(5,2) DEFAULT 0, -- procent rabatu
    FOREIGN KEY (ZamowienieID) REFERENCES Zamowienia(ZamowienieID),
    FOREIGN KEY (ProduktID) REFERENCES Produkty(ProduktID)
);

CREATE TABLE Produkty_Dostawcy (
    ProduktDostawcaID INT IDENTITY(1,1) PRIMARY KEY,
    ProduktID INT NOT NULL,
    DostawcaID INT NOT NULL,
    CenaZakupu DECIMAL(10,2),
    MinimalnaIlosc INT DEFAULT 1,
    CzasDostawy INT, -- dni
    FOREIGN KEY (ProduktID) REFERENCES Produkty(ProduktID),
    FOREIGN KEY (DostawcaID) REFERENCES Dostawcy(DostawcaID)
);

-- ========================================
-- TWORZENIE INDEKSÓW
-- ========================================

-- Indeksy dla lepszej wydajności
CREATE INDEX IX_Produkty_Kategoria ON Produkty(KategoriaID);
CREATE INDEX IX_Produkty_Cena ON Produkty(Cena);
CREATE INDEX IX_Produkty_StanMagazynowy ON Produkty(StanMagazynowy);
CREATE INDEX IX_Klienci_Miasto ON Klienci(Miasto);
CREATE INDEX IX_Klienci_Email ON Klienci(Email);
CREATE INDEX IX_Zamowienia_Klient ON Zamowienia(KlientID);
CREATE INDEX IX_Zamowienia_Data ON Zamowienia(DataZamowienia);
CREATE INDEX IX_Zamowienia_Status ON Zamowienia(Status);
CREATE INDEX IX_SzczegółyZamowienia_Zamowienie ON SzczegółyZamowienia(ZamowienieID);
CREATE INDEX IX_SzczegółyZamowienia_Produkt ON SzczegółyZamowienia(ProduktID);

-- ========================================
-- TWORZENIE WIDOKÓW
-- ========================================

-- Widok: Produkty z kategorią
CREATE VIEW v_ProduktyZKategoria AS
SELECT 
    p.ProduktID,
    p.Nazwa,
    p.KodProduktu,
    k.NazwaKategorii,
    p.Cena,
    p.StanMagazynowy,
    p.Opis,
    p.DataDodania
FROM Produkty p
LEFT JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
WHERE p.CzyAktywny = 1;
GO

-- Widok: Zamówienia z klientami
CREATE VIEW v_ZamowieniaZKlientami AS
SELECT 
    z.ZamowienieID,
    z.DataZamowienia,
    k.Imie,
    k.Nazwisko,
    k.Email,
    k.Miasto,
    z.WartoscZamowienia,
    z.Status
FROM Zamowienia z
JOIN Klienci k ON z.KlientID = k.KlientID;
GO

-- ========================================
-- PROCEDURY I FUNKCJE
-- ========================================

-- Procedura: Dodawanie nowego produktu
CREATE OR ALTER PROCEDURE sp_DodajProdukt
    @Nazwa NVARCHAR(100),
    @KodProduktu NVARCHAR(20),
    @KategoriaID INT,
    @Cena DECIMAL(10,2),
    @StanPoczatkowy INT = 0,
    @Opis NVARCHAR(500) = NULL
AS
BEGIN
    INSERT INTO Produkty (Nazwa, KodProduktu, KategoriaID, Cena, StanMagazynowy, Opis)
    VALUES (@Nazwa, @KodProduktu, @KategoriaID, @Cena, @StanPoczatkowy, @Opis);
    
    SELECT SCOPE_IDENTITY() AS NowyProduktID;
END
GO

-- Funkcja: Obliczanie wieku
CREATE OR ALTER FUNCTION fn_ObliczWiek(@DataUrodzenia DATE)
RETURNS INT
AS
BEGIN
    DECLARE @Wiek INT;
    SET @Wiek = DATEDIFF(year, @DataUrodzenia, GETDATE());
    
    -- Korekta jeśli urodziny w tym roku jeszcze nie były
    IF DATEADD(year, @Wiek, @DataUrodzenia) > GETDATE()
        SET @Wiek = @Wiek - 1;
    
    RETURN @Wiek;
END
GO

-- Procedura: Raport sprzedaży
CREATE OR ALTER PROCEDURE sp_RaportSprzedazy
    @DataOd DATE,
    @DataDo DATE
AS
BEGIN
    SELECT 
        p.Nazwa AS NazwaProduktu,
        k.NazwaKategorii,
        SUM(sz.Ilosc) AS LiczbaSprzedanych,
        SUM(sz.Ilosc * sz.CenaJednostkowa * (1 - sz.Rabat/100)) AS Przychod,
        AVG(sz.CenaJednostkowa) AS SredniaCena
    FROM SzczegółyZamowienia sz
    JOIN Produkty p ON sz.ProduktID = p.ProduktID
    LEFT JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
    JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia BETWEEN @DataOd AND @DataDo
    GROUP BY p.ProduktID, p.Nazwa, k.NazwaKategorii
    ORDER BY Przychod DESC;
END
GO

PRINT 'Baza danych KursTSQL została utworzona pomyślnie!';
PRINT 'Utworzone tabele:';
PRINT '- Kategorie';
PRINT '- Produkty'; 
PRINT '- Klienci';
PRINT '- Zamowienia';
PRINT '- SzczegółyZamowienia';
PRINT '- Dostawcy';
PRINT '- Produkty_Dostawcy';
PRINT '';
PRINT 'Następny krok: Uruchom skrypt insert_sample_data.sql aby dodać przykładowe dane.';
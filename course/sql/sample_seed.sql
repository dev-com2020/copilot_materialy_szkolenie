USE KursSQL;
GO

SET NOCOUNT ON;

-- Kategorie
INSERT INTO dbo.Kategoria (Nazwa) VALUES
  (N'Książki'),
  (N'Elektronika'),
  (N'AGD'),
  (N'Zabawki');

-- Klienci
INSERT INTO dbo.Klient (Imie, Nazwisko, Email, Telefon, Miasto, DataRejestracji) VALUES
  (N'Anna',  N'Kowalska',  N'anna.kowalska@example.com',  NULL,            N'Warszawa', '2024-01-15'),
  (N'Jan',   N'Nowak',     N'jan.nowak@example.com',      N'+48111222333', N'Kraków',   '2024-02-10'),
  (N'Piotr', N'Zieliński', N'piotr.z@example.com',        N'+48555666777', N'Gdańsk',   '2024-03-05'),
  (N'Olga',  N'Wiśniewska',N'owisniewska@example.com',    NULL,            N'Poznań',   '2024-04-20');

-- Produkty
INSERT INTO dbo.Produkt (Nazwa, KategoriaId, CenaNetto) VALUES
  (N'SQL Cookbook',           1, 120.00),
  (N'Start with SQL',         1,  45.00),
  (N'Smartphone X',           2, 2499.00),
  (N'Smartwatch Y',           2,  699.00),
  (N'Suszarka do włosów',     3,  159.00),
  (N'Sokowirówka',            3,  399.00),
  (N'Samochodzik zdalny',     4,  129.00),
  (N'Szachy drewniane',       4,   89.00);

-- Zamówienia
INSERT INTO dbo.Zamowienie (KlientId, DataZamowienia, MiastoDostawy) VALUES
  (1, '2024-05-02', N'Warszawa'),
  (2, '2024-06-15', N'Kraków'),
  (3, '2024-07-01', N'Gdańsk'),
  (4, '2024-08-20', N'Poznań'),
  (1, '2025-01-05', N'Warszawa');

-- Pozycje zamówień
INSERT INTO dbo.PozycjaZamowienia (ZamowienieId, ProduktId, Ilosc, CenaNetto) VALUES
  (1, 1, 1, 120.00),
  (1, 4, 1, 699.00),
  (2, 3, 1, 2499.00),
  (2, 8, 2,  89.00),
  (3, 2, 1,  45.00),
  (3, 5, 1, 159.00),
  (4, 6, 1, 399.00),
  (5, 7, 3, 129.00);

-- Sprawdzenie
SELECT COUNT(*) AS LiczbaKlientow FROM dbo.Klient;
SELECT COUNT(*) AS LiczbaProduktow FROM dbo.Produkt;
SELECT COUNT(*) AS LiczbaZamowien FROM dbo.Zamowienie;
SELECT COUNT(*) AS LiczbaPozycji FROM dbo.PozycjaZamowienia;


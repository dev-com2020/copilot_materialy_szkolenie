-- Skrypt tworzący przykładową bazę danych SklepInternetowy
-- Kompatybilny z Microsoft SQL Server 2016+

-- Usuń bazę jeśli istnieje
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'SklepInternetowy')
BEGIN
    ALTER DATABASE SklepInternetowy SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SklepInternetowy;
END
GO

-- Utwórz nową bazę danych
CREATE DATABASE SklepInternetowy;
GO

USE SklepInternetowy;
GO

-- Tabela Kategorie
CREATE TABLE Kategorie (
    KategoriaID INT IDENTITY(1,1) PRIMARY KEY,
    NazwaKategorii NVARCHAR(50) NOT NULL,
    Opis NVARCHAR(MAX)
);

-- Tabela Dostawcy
CREATE TABLE Dostawcy (
    DostawcaID INT IDENTITY(1,1) PRIMARY KEY,
    NazwaDostawcy NVARCHAR(100) NOT NULL,
    NIP NVARCHAR(20),
    Telefon NVARCHAR(20),
    Email NVARCHAR(100),
    Adres NVARCHAR(200),
    Miasto NVARCHAR(50),
    KodPocztowy NVARCHAR(10),
    Kraj NVARCHAR(50) DEFAULT 'Polska'
);

-- Tabela Produkty
CREATE TABLE Produkty (
    ProduktID INT IDENTITY(1,1) PRIMARY KEY,
    NazwaProduktu NVARCHAR(100) NOT NULL,
    KodProduktu NVARCHAR(20),
    KategoriaID INT FOREIGN KEY REFERENCES Kategorie(KategoriaID),
    DostawcaID INT FOREIGN KEY REFERENCES Dostawcy(DostawcaID),
    Cena DECIMAL(10,2) NOT NULL,
    StanMagazynowy INT DEFAULT 0,
    MinimalnyStanMagazynowy INT DEFAULT 10,
    Opis NVARCHAR(MAX),
    DataDodania DATETIME DEFAULT GETDATE(),
    Aktywny BIT DEFAULT 1,
    Promocja BIT DEFAULT 0,
    Waga DECIMAL(10,3),
    SredniaOcena DECIMAL(3,2)
);

-- Tabela Adresy
CREATE TABLE Adresy (
    AdresID INT IDENTITY(1,1) PRIMARY KEY,
    Ulica NVARCHAR(100),
    NumerDomu NVARCHAR(20),
    Miasto NVARCHAR(50) NOT NULL,
    KodPocztowy NVARCHAR(10) NOT NULL,
    Wojewodztwo NVARCHAR(50),
    Kraj NVARCHAR(50) DEFAULT 'Polska'
);

-- Tabela Klienci
CREATE TABLE Klienci (
    KlientID INT IDENTITY(1,1) PRIMARY KEY,
    Imie NVARCHAR(50) NOT NULL,
    Nazwisko NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Telefon NVARCHAR(20),
    DataRejestracji DATETIME DEFAULT GETDATE(),
    AdresID INT FOREIGN KEY REFERENCES Adresy(AdresID),
    TypKlienta NVARCHAR(20) DEFAULT 'Zwykły',
    Aktywny BIT DEFAULT 1
);

-- Tabela Pracownicy
CREATE TABLE Pracownicy (
    PracownikID INT IDENTITY(1,1) PRIMARY KEY,
    Imie NVARCHAR(50) NOT NULL,
    Nazwisko NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Telefon NVARCHAR(20),
    DataZatrudnienia DATE NOT NULL,
    DataUrodzenia DATE,
    Stanowisko NVARCHAR(50),
    Departament NVARCHAR(50),
    DepartamentID INT,
    ManagerID INT FOREIGN KEY REFERENCES Pracownicy(PracownikID),
    Wynagrodzenie DECIMAL(10,2),
    OcenaRoczna INT CHECK (OcenaRoczna BETWEEN 1 AND 5)
);

-- Tabela Zamowienia
CREATE TABLE Zamowienia (
    ZamowienieID INT IDENTITY(1,1) PRIMARY KEY,
    KlientID INT FOREIGN KEY REFERENCES Klienci(KlientID),
    PracownikID INT FOREIGN KEY REFERENCES Pracownicy(PracownikID),
    DataZamowienia DATETIME DEFAULT GETDATE(),
    DataRealizacji DATETIME,
    Status NVARCHAR(20) DEFAULT 'Nowe',
    Miasto NVARCHAR(50),
    AdresDostawy NVARCHAR(200),
    Reklamacja BIT DEFAULT 0,
    Ekspres BIT DEFAULT 0
);

-- Tabela SzczegolyZamowienia
CREATE TABLE SzczegolyZamowienia (
    SzczegolyID INT IDENTITY(1,1) PRIMARY KEY,
    ZamowienieID INT FOREIGN KEY REFERENCES Zamowienia(ZamowienieID),
    ProduktID INT FOREIGN KEY REFERENCES Produkty(ProduktID),
    Ilosc INT NOT NULL CHECK (Ilosc > 0),
    Cena DECIMAL(10,2) NOT NULL,
    Rabat DECIMAL(5,2) DEFAULT 0
);

-- Tabela Zwroty
CREATE TABLE Zwroty (
    ZwrotID INT IDENTITY(1,1) PRIMARY KEY,
    SzczegolyID INT FOREIGN KEY REFERENCES SzczegolyZamowienia(SzczegolyID),
    DataZwrotu DATETIME DEFAULT GETDATE(),
    Powod NVARCHAR(MAX),
    Status NVARCHAR(20) DEFAULT 'W trakcie'
);

-- Tabela Polecenia
CREATE TABLE Polecenia (
    PoleceniaID INT IDENTITY(1,1) PRIMARY KEY,
    PolecajacyKlientID INT FOREIGN KEY REFERENCES Klienci(KlientID),
    PoleconyKlientID INT FOREIGN KEY REFERENCES Klienci(KlientID),
    DataPolecenia DATETIME DEFAULT GETDATE()
);

-- Tabela DostawcyProdukty (dla sprawdzania dostępności u dostawcy)
CREATE TABLE DostawcyProdukty (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    ProduktID INT FOREIGN KEY REFERENCES Produkty(ProduktID),
    DostawcaID INT FOREIGN KEY REFERENCES Dostawcy(DostawcaID),
    StanUDostawcy INT DEFAULT 0
);

-- Tabela SystemLogs (dla ćwiczeń parsowania)
CREATE TABLE SystemLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    LogEntry NVARCHAR(MAX),
    DataWpisu DATETIME DEFAULT GETDATE()
);

-- Indeksy dla wydajności
CREATE INDEX IX_Produkty_Kategoria ON Produkty(KategoriaID);
CREATE INDEX IX_Produkty_Dostawca ON Produkty(DostawcaID);
CREATE INDEX IX_Zamowienia_Klient ON Zamowienia(KlientID);
CREATE INDEX IX_Zamowienia_Data ON Zamowienia(DataZamowienia);
CREATE INDEX IX_SzczegolyZamowienia_Zamowienie ON SzczegolyZamowienia(ZamowienieID);
CREATE INDEX IX_SzczegolyZamowienia_Produkt ON SzczegolyZamowienia(ProduktID);

-- Wypełnienie danymi przykładowymi

-- Kategorie
INSERT INTO Kategorie (NazwaKategorii, Opis) VALUES
('Elektronika', 'Smartfony, laptopy, akcesoria'),
('Odzież', 'Ubrania damskie, męskie i dziecięce'),
('Książki', 'Literatura, poradniki, audiobooki'),
('Dom i Ogród', 'Meble, dekoracje, narzędzia'),
('Sport', 'Sprzęt sportowy, odzież sportowa'),
('Zabawki', 'Zabawki dla dzieci wszystkich grup wiekowych'),
('Kosmetyki', 'Perfumy, kosmetyki pielęgnacyjne'),
('Żywność', 'Produkty spożywcze, napoje'),
('Motoryzacja', 'Akcesoria samochodowe, części'),
('Bestsellery', 'Najlepiej sprzedające się produkty');

-- Dostawcy
INSERT INTO Dostawcy (NazwaDostawcy, NIP, Telefon, Email, Adres, Miasto, KodPocztowy) VALUES
('TechPol Sp. z o.o.', '123-456-78-90', '22-123-4567', 'kontakt@techpol.pl', 'ul. Technologiczna 15', 'Warszawa', '00-001'),
('ModaStyle S.A.', '234-567-89-01', '12-345-6789', 'biuro@modastyle.pl', 'ul. Modowa 23', 'Kraków', '30-001'),
('KsiegarniaOnline', '345-678-90-12', '71-234-5678', 'zamowienia@ksiegarnia.pl', 'ul. Literacka 7', 'Wrocław', '50-001'),
('DomExpert', '456-789-01-23', '61-345-6789', 'info@domexpert.pl', 'ul. Domowa 45', 'Poznań', '60-001'),
('SportMax', '567-890-12-34', '58-234-5678', 'sklep@sportmax.pl', 'ul. Sportowa 12', 'Gdańsk', '80-001'),
('ZabawkowoSC', '678-901-23-45', '42-345-6789', 'hurt@zabawkowo.pl', 'ul. Radosna 88', 'Łódź', '90-001'),
('BeautyPro', '789-012-34-56', '22-456-7890', 'zamowienia@beautypro.pl', 'ul. Piękna 3', 'Warszawa', '00-002'),
('FoodMarket', '890-123-45-67', '22-567-8901', 'dostawy@foodmarket.pl', 'ul. Smaczna 99', 'Warszawa', '00-003'),
('AutoParts', '901-234-56-78', '32-678-9012', 'sklep@autoparts.pl', 'ul. Motorowa 55', 'Katowice', '40-001'),
('MegaHurt', '012-345-67-89', '22-789-0123', 'biuro@megahurt.pl', 'ul. Hurtowa 111', 'Warszawa', '00-004');

-- Adresy dla klientów
INSERT INTO Adresy (Ulica, NumerDomu, Miasto, KodPocztowy, Wojewodztwo) VALUES
('ul. Kwiatowa', '12A', 'Warszawa', '00-100', 'Mazowieckie'),
('ul. Słoneczna', '45', 'Kraków', '30-200', 'Małopolskie'),
('ul. Parkowa', '7/3', 'Wrocław', '50-300', 'Dolnośląskie'),
('ul. Leśna', '23B', 'Poznań', '60-400', 'Wielkopolskie'),
('ul. Morska', '88', 'Gdańsk', '80-500', 'Pomorskie'),
('ul. Polna', '15', 'Łódź', '90-600', 'Łódzkie'),
('ul. Ogrodowa', '34/2', 'Lublin', '20-700', 'Lubelskie'),
('ul. Wiejska', '56', 'Katowice', '40-800', 'Śląskie'),
('ul. Szkolna', '9', 'Białystok', '15-900', 'Podlaskie'),
('ul. Kolejowa', '78A', 'Szczecin', '70-100', 'Zachodniopomorskie'),
('ul. Krótka', '3', 'Warszawa', '01-200', 'Mazowieckie'),
('ul. Długa', '123', 'Kraków', '31-300', 'Małopolskie'),
('ul. Szeroka', '45/8', 'Warszawa', '02-400', 'Mazowieckie'),
('ul. Wąska', '67', 'Gdynia', '81-500', 'Pomorskie'),
('ul. Główna', '90', 'Rzeszów', '35-600', 'Podkarpackie');

-- Produkty
INSERT INTO Produkty (NazwaProduktu, KodProduktu, KategoriaID, DostawcaID, Cena, StanMagazynowy, MinimalnyStanMagazynowy, Opis, Promocja, Waga, SredniaOcena) VALUES
-- Elektronika
('Laptop ProBook 15', 'LAP001', 1, 1, 3499.99, 25, 5, 'Laptop biznesowy, Intel i5, 8GB RAM, 512GB SSD', 0, 2.1, 4.5),
('Smartfon Galaxy Pro', 'TEL001', 1, 1, 2799.99, 50, 10, 'Smartfon 5G, 128GB, potrójny aparat', 1, 0.195, 4.7),
('Słuchawki bezprzewodowe AirMax', 'SLU001', 1, 1, 399.99, 100, 20, 'Słuchawki z redukcją szumów', 0, 0.250, 4.3),
('Tablet MediaPad 10', 'TAB001', 1, 1, 1299.99, 30, 5, 'Tablet 10 cali, 64GB', 0, 0.480, 4.2),
('Klawiatura mechaniczna RGB', 'KLA001', 1, 1, 299.99, 75, 15, 'Klawiatura dla graczy z podświetleniem RGB', 0, 1.2, 4.6),

-- Odzież
('Koszulka polo męska', 'ODZ001', 2, 2, 89.99, 200, 50, 'Koszulka polo, 100% bawełna', 0, 0.200, 4.4),
('Jeansy damskie slim', 'ODZ002', 2, 2, 149.99, 150, 30, 'Jeansy damskie, krój slim', 1, 0.400, 4.3),
('Kurtka zimowa męska', 'ODZ003', 2, 2, 399.99, 80, 20, 'Kurtka zimowa wodoodporna', 0, 1.500, 4.5),
('Sukienka letnia', 'ODZ004', 2, 2, 129.99, 120, 25, 'Sukienka w kwiaty, rozmiary S-XL', 0, 0.300, 4.6),
('Bluza z kapturem', 'ODZ005', 2, 2, 119.99, 180, 40, 'Bluza unisex z kapturem', 0, 0.500, 4.2),

-- Książki
('Python dla początkujących', 'KSI001', 3, 3, 49.99, 60, 10, 'Podręcznik programowania w Pythonie', 0, 0.600, 4.8),
('Kulinarna podróż', 'KSI002', 3, 3, 39.99, 80, 15, 'Książka kucharska z przepisami z całego świata', 0, 0.800, 4.5),
('Kryminał: Mroczna tajemnica', 'KSI003', 3, 3, 34.99, 100, 20, 'Bestseller kryminalny', 1, 0.400, 4.6),
('Historia Polski', 'KSI004', 3, 3, 59.99, 40, 10, 'Kompendium historii Polski', 0, 1.200, 4.3),
('Poradnik: Zdrowe życie', 'KSI005', 3, 3, 29.99, 90, 20, 'Jak żyć zdrowo i szczęśliwie', 0, 0.350, 4.1),

-- Dom i Ogród
('Lampa stojąca LED', 'DOM001', 4, 4, 199.99, 45, 10, 'Nowoczesna lampa stojąca LED', 0, 3.500, 4.4),
('Zestaw garnków ceramicznych', 'DOM002', 4, 4, 299.99, 35, 8, 'Zestaw 5 garnków z pokrywkami', 0, 4.200, 4.7),
('Dywan 160x230cm', 'DOM003', 4, 4, 449.99, 20, 5, 'Dywan do salonu, wzór geometryczny', 0, 8.000, 4.2),
('Regał na książki', 'DOM004', 4, 4, 349.99, 30, 5, 'Regał 5-półkowy, kolor dąb', 1, 25.000, 4.5),
('Zestaw narzędzi 108 el.', 'DOM005', 4, 4, 189.99, 50, 10, 'Profesjonalny zestaw narzędzi', 0, 5.500, 4.6),

-- Sport
('Rower górski 27.5"', 'SPO001', 5, 5, 1499.99, 15, 3, 'Rower górski, 21 przerzutek', 0, 14.000, 4.7),
('Mata do jogi', 'SPO002', 5, 5, 79.99, 120, 30, 'Mata antypoślizgowa 180x60cm', 0, 1.200, 4.4),
('Hantle 2x5kg', 'SPO003', 5, 5, 89.99, 80, 20, 'Zestaw hantli z powłoką gumową', 0, 10.000, 4.5),
('Piłka do koszykówki', 'SPO004', 5, 5, 69.99, 100, 25, 'Piłka oficjalny rozmiar 7', 0, 0.620, 4.3),
('Koszulka biegowa męska', 'SPO005', 5, 5, 59.99, 150, 40, 'Koszulka oddychająca, technologia DryFit', 1, 0.150, 4.6),

-- Zabawki
('Klocki konstrukcyjne 500 el.', 'ZAB001', 6, 6, 129.99, 70, 15, 'Klocki dla dzieci 4+', 0, 2.000, 4.8),
('Lalka interaktywna', 'ZAB002', 6, 6, 89.99, 60, 12, 'Lalka mówiąca 20 zwrotów', 0, 0.800, 4.2),
('Samochód zdalnie sterowany', 'ZAB003', 6, 6, 149.99, 40, 8, 'Samochód RC, zasięg 50m', 1, 1.500, 4.5),
('Puzzle 1000 elementów', 'ZAB004', 6, 6, 39.99, 100, 25, 'Puzzle z widokiem Krakowa', 0, 0.600, 4.4),
('Gra planszowa rodzinna', 'ZAB005', 6, 6, 79.99, 80, 20, 'Gra dla 2-6 graczy, wiek 8+', 0, 1.200, 4.6),

-- Kosmetyki
('Perfumy damskie Floral 50ml', 'KOS001', 7, 7, 189.99, 50, 10, 'Kwiatowo-owocowa kompozycja', 0, 0.150, 4.5),
('Krem do twarzy na dzień', 'KOS002', 7, 7, 59.99, 100, 25, 'Krem nawilżający z filtrem SPF15', 0, 0.050, 4.3),
('Zestaw do makijażu', 'KOS003', 7, 7, 129.99, 40, 10, 'Paleta 24 cieni, tusze, pomadki', 1, 0.400, 4.6),
('Szampon do włosów 400ml', 'KOS004', 7, 7, 24.99, 200, 50, 'Szampon do włosów normalnych', 0, 0.420, 4.1),
('Balsam do ciała 200ml', 'KOS005', 7, 7, 34.99, 150, 40, 'Balsam nawilżający z masłem shea', 0, 0.220, 4.4),

-- Żywność
('Kawa ziarnista 1kg', 'ZYW001', 8, 8, 49.99, 100, 30, 'Kawa arabica 100%', 0, 1.000, 4.7),
('Czekolada gorzka 70%', 'ZYW002', 8, 8, 12.99, 200, 50, 'Czekolada premium 100g', 0, 0.100, 4.5),
('Oliwa z oliwek 1L', 'ZYW003', 8, 8, 39.99, 80, 20, 'Oliwa extra virgin', 0, 1.100, 4.6),
('Herbata zielona 100 torebek', 'ZYW004', 8, 8, 19.99, 150, 40, 'Herbata zielona sencha', 1, 0.200, 4.3),
('Miód lipowy 400g', 'ZYW005', 8, 8, 29.99, 60, 15, 'Miód z pasiek podkarpackich', 0, 0.600, 4.8),

-- Motoryzacja
('Olej silnikowy 5W30 4L', 'MOT001', 9, 9, 89.99, 50, 15, 'Olej syntetyczny', 0, 4.200, 4.4),
('Dywaniki samochodowe uniwersalne', 'MOT002', 9, 9, 79.99, 70, 20, 'Komplet 4 dywaników gumowych', 0, 3.000, 4.2),
('Ładowarka samochodowa USB', 'MOT003', 9, 9, 29.99, 150, 40, 'Ładowarka 2x USB, Quick Charge', 0, 0.050, 4.5),
('Zapach samochodowy', 'MOT004', 9, 9, 14.99, 200, 50, 'Zapach o aromacie nowego samochodu', 1, 0.100, 4.0),
('Organizer do bagażnika', 'MOT005', 9, 9, 49.99, 60, 15, 'Organizer składany z kieszeniami', 0, 1.500, 4.3),

-- Produkty do kategorii Bestsellery (duplikaty z różnych kategorii z lepszymi cenami)
('Laptop ProBook 15 - BESTSELLER', 'BEST001', 10, 1, 3299.99, 30, 10, 'Laptop biznesowy - oferta specjalna', 1, 2.1, 4.8),
('Smartfon Galaxy Pro - BESTSELLER', 'BEST002', 10, 1, 2599.99, 40, 10, 'Smartfon 5G - cena promocyjna', 1, 0.195, 4.9),
('Klocki konstrukcyjne 500 el. - MEGA ZESTAW', 'BEST003', 10, 6, 99.99, 50, 15, 'Bestseller - klocki w super cenie', 1, 2.000, 4.9);

-- Klienci
INSERT INTO Klienci (Imie, Nazwisko, Email, Telefon, DataRejestracji, AdresID, TypKlienta) VALUES
('Jan', 'Kowalski', 'jan.kowalski@email.com', '123456789', '2022-01-15', 1, 'VIP'),
('Anna', 'Nowak', 'anna.nowak@email.com', '234567890', '2022-03-20', 2, 'Stały'),
('Piotr', 'Wiśniewski', 'piotr.wisniewski@email.com', '345678901', '2022-06-10', 3, 'Zwykły'),
('Maria', 'Wójcik', 'maria.wojcik@email.com', '456789012', '2022-09-05', 4, 'VIP'),
('Krzysztof', 'Kowalczyk', 'krzysztof.kowalczyk@email.com', '567890123', '2023-01-12', 5, 'Stały'),
('Ewa', 'Kamińska', 'ewa.kaminska@email.com', '678901234', '2023-02-28', 6, 'Zwykły'),
('Andrzej', 'Lewandowski', 'andrzej.lewandowski@email.com', '789012345', '2023-04-15', 7, 'Stały'),
('Katarzyna', 'Zielińska', 'katarzyna.zielinska@email.com', '890123456', '2023-05-20', 8, 'VIP'),
('Tomasz', 'Szymański', 'tomasz.szymanski@email.com', '901234567', '2023-07-01', 9, 'Zwykły'),
('Agnieszka', 'Woźniak', 'agnieszka.wozniak@email.com', '012345678', '2023-08-10', 10, 'Stały'),
('Michał', 'Kozłowski', 'michal.kozlowski@email.com', '112233445', '2023-09-15', 11, 'Zwykły'),
('Magdalena', 'Jankowska', 'magdalena.jankowska@email.com', '223344556', '2023-10-20', 12, 'VIP'),
('Robert', 'Mazur', 'robert.mazur@email.com', '334455667', '2023-11-25', 13, 'Stały'),
('Joanna', 'Krawczyk', 'joanna.krawczyk@email.com', '445566778', '2023-12-30', 14, 'Zwykły'),
('Paweł', 'Piotrowski', 'pawel.piotrowski@email.com', '556677889', '2024-01-05', 15, 'Stały'),
('Monika', 'Grabowska', 'monika.grabowska@email.com', NULL, '2024-02-10', 1, 'Zwykły'),
('Łukasz', 'Zając', 'lukasz.zajac@email.com', '778899001', '2024-03-15', 2, 'VIP'),
('Karolina', 'Król', 'karolina.krol@email.com', '889900112', '2024-04-20', 3, 'Stały'),
('Marcin', 'Wieczorek', 'marcin.wieczorek@email.com', NULL, '2024-05-25', 4, 'Zwykły'),
('Aleksandra', 'Jabłońska', 'aleksandra.jablonska@email.com', '990011223', '2024-06-30', 5, 'Stały');

-- Pracownicy
INSERT INTO Pracownicy (Imie, Nazwisko, Email, Telefon, DataZatrudnienia, DataUrodzenia, Stanowisko, Departament, DepartamentID, ManagerID, Wynagrodzenie, OcenaRoczna) VALUES
('Adam', 'Dyrektor', 'adam.dyrektor@firma.pl', '111111111', '2020-01-01', '1975-05-15', 'Dyrektor', 'Zarząd', 1, NULL, 15000, 5),
('Barbara', 'Manager', 'barbara.manager@firma.pl', '222222222', '2020-03-01', '1980-08-20', 'Kierownik IT', 'IT', 2, 1, 10000, 5),
('Cezary', 'Programista', 'cezary.programista@firma.pl', '333333333', '2021-06-15', '1990-12-10', 'Senior Developer', 'IT', 2, 2, 8000, 4),
('Dorota', 'Sprzedawca', 'dorota.sprzedawca@firma.pl', '444444444', '2021-09-01', '1985-03-25', 'Kierownik Sprzedaży', 'Sales', 3, 1, 9000, 5),
('Emil', 'Support', 'emil.support@firma.pl', '555555555', '2022-01-10', '1992-07-30', 'Specjalista', 'Support', 4, 4, 5500, 3),
('Franciszek', 'Junior', 'franciszek.junior@firma.pl', '666666666', '2023-03-20', '1995-11-15', 'Junior Developer', 'IT', 2, 2, 4500, 3),
('Grażyna', 'Księgowa', 'grazyna.ksiegowa@firma.pl', '777777777', '2020-06-01', '1978-04-18', 'Główna Księgowa', 'Finanse', 5, 1, 8500, 4),
('Henryk', 'Magazynier', 'henryk.magazynier@firma.pl', '888888888', '2021-02-15', '1988-09-22', 'Kierownik Magazynu', 'Logistyka', 6, 1, 6000, 4),
('Irena', 'HR', 'irena.hr@firma.pl', '999999999', '2022-05-01', '1982-12-05', 'Specjalista HR', 'HR', 7, 1, 6500, 4),
('Jacek', 'Analityk', 'jacek.analityk@firma.pl', '000000000', '2023-07-15', '1993-06-28', 'Analityk Biznesowy', 'IT', 2, 2, 7000, 4);

-- Zamówienia z różnych okresów
DECLARE @i INT = 1;
DECLARE @StartDate DATETIME = '2023-01-01';
DECLARE @EndDate DATETIME = GETDATE();

WHILE @i <= 500
BEGIN
    DECLARE @RandomDays INT = ABS(CHECKSUM(NEWID())) % DATEDIFF(DAY, @StartDate, @EndDate);
    DECLARE @OrderDate DATETIME = DATEADD(DAY, @RandomDays, @StartDate);
    DECLARE @KlientID INT = (ABS(CHECKSUM(NEWID())) % 20) + 1;
    DECLARE @PracownikID INT = (ABS(CHECKSUM(NEWID())) % 10) + 1;
    DECLARE @Status NVARCHAR(20) = CASE (ABS(CHECKSUM(NEWID())) % 5)
        WHEN 0 THEN 'Nowe'
        WHEN 1 THEN 'W realizacji'
        WHEN 2 THEN 'Wysłane'
        WHEN 3 THEN 'Dostarczone'
        ELSE 'Dostarczone'
    END;
    
    INSERT INTO Zamowienia (KlientID, PracownikID, DataZamowienia, DataRealizacji, Status, Miasto, AdresDostawy, Reklamacja, Ekspres)
    SELECT 
        @KlientID,
        @PracownikID,
        @OrderDate,
        CASE WHEN @Status = 'Dostarczone' THEN DATEADD(DAY, (ABS(CHECKSUM(NEWID())) % 7) + 1, @OrderDate) ELSE NULL END,
        @Status,
        a.Miasto,
        a.Ulica + ' ' + a.NumerDomu,
        CASE WHEN (ABS(CHECKSUM(NEWID())) % 100) < 5 THEN 1 ELSE 0 END,
        CASE WHEN (ABS(CHECKSUM(NEWID())) % 100) < 20 THEN 1 ELSE 0 END
    FROM Klienci k
    INNER JOIN Adresy a ON k.AdresID = a.AdresID
    WHERE k.KlientID = @KlientID;
    
    SET @i = @i + 1;
END;

-- Szczegóły zamówień
DECLARE @ZamowienieID INT;
DECLARE zamowienia_cursor CURSOR FOR SELECT ZamowienieID FROM Zamowienia;

OPEN zamowienia_cursor;
FETCH NEXT FROM zamowienia_cursor INTO @ZamowienieID;

WHILE @@FETCH_STATUS = 0
BEGIN
    DECLARE @LiczbaPozycji INT = (ABS(CHECKSUM(NEWID())) % 5) + 1;
    DECLARE @j INT = 1;
    
    WHILE @j <= @LiczbaPozycji
    BEGIN
        DECLARE @ProduktID INT = (ABS(CHECKSUM(NEWID())) % 43) + 1;
        DECLARE @Ilosc INT = (ABS(CHECKSUM(NEWID())) % 5) + 1;
        
        -- Sprawdź czy produkt już nie jest w zamówieniu
        IF NOT EXISTS (SELECT 1 FROM SzczegolyZamowienia WHERE ZamowienieID = @ZamowienieID AND ProduktID = @ProduktID)
        BEGIN
            INSERT INTO SzczegolyZamowienia (ZamowienieID, ProduktID, Ilosc, Cena, Rabat)
            SELECT 
                @ZamowienieID,
                @ProduktID,
                @Ilosc,
                p.Cena,
                CASE WHEN p.Promocja = 1 THEN 10 ELSE 0 END
            FROM Produkty p
            WHERE p.ProduktID = @ProduktID;
        END
        
        SET @j = @j + 1;
    END;
    
    FETCH NEXT FROM zamowienia_cursor INTO @ZamowienieID;
END;

CLOSE zamowienia_cursor;
DEALLOCATE zamowienia_cursor;

-- Dodaj kilka zwrotów
INSERT INTO Zwroty (SzczegolyID, DataZwrotu, Powod, Status)
SELECT TOP 20
    SzczegolyID,
    DATEADD(DAY, (ABS(CHECKSUM(NEWID())) % 30) + 1, z.DataZamowienia),
    CASE (ABS(CHECKSUM(NEWID())) % 4)
        WHEN 0 THEN 'Produkt niezgodny z opisem'
        WHEN 1 THEN 'Uszkodzony podczas transportu'
        WHEN 2 THEN 'Pomyłka w zamówieniu'
        ELSE 'Zmiana decyzji'
    END,
    CASE (ABS(CHECKSUM(NEWID())) % 3)
        WHEN 0 THEN 'W trakcie'
        WHEN 1 THEN 'Zaakceptowany'
        ELSE 'Odrzucony'
    END
FROM SzczegolyZamowienia sz
INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE z.Status = 'Dostarczone'
ORDER BY NEWID();

-- Dodaj polecenia klientów
INSERT INTO Polecenia (PolecajacyKlientID, PoleconyKlientID, DataPolecenia)
VALUES
(1, 16, '2024-01-15'),
(1, 17, '2024-02-20'),
(4, 18, '2024-03-10'),
(8, 19, '2024-04-05'),
(12, 20, '2024-05-15');

-- Przykładowe logi systemowe
INSERT INTO SystemLogs (LogEntry) VALUES
('2024-01-15 10:23:45 INFO Aplikacja uruchomiona pomyślnie'),
('2024-01-15 10:25:12 WARNING Wolne zapytanie: SELECT * FROM Zamowienia (czas: 2.5s)'),
('2024-01-15 11:45:33 ERROR Błąd połączenia z bazą danych: timeout'),
('2024-01-15 14:20:18 INFO Użytkownik jan.kowalski zalogowany'),
('2024-01-15 15:55:07 ERROR Nieudana próba logowania dla użytkownika: admin'),
('2024-01-15 16:30:22 INFO Zakończono proces backupu bazy danych'),
('2024-01-16 09:15:45 WARNING Niski stan magazynowy dla produktu ID: 15'),
('2024-01-16 10:45:00 INFO Wygenerowano raport miesięczny'),
('2024-01-16 13:20:33 ERROR Błąd podczas przetwarzania płatności: niewystarczające środki'),
('2024-01-16 16:00:00 INFO System maintenance completed successfully');

-- Uzupełnij dostępność u dostawców
INSERT INTO DostawcyProdukty (ProduktID, DostawcaID, StanUDostawcy)
SELECT p.ProduktID, p.DostawcaID, (ABS(CHECKSUM(NEWID())) % 500) + 100
FROM Produkty p;

PRINT 'Baza danych SklepInternetowy została utworzona i wypełniona danymi przykładowymi.';
PRINT 'Liczba rekordów w głównych tabelach:';
PRINT '- Kategorie: ' + CAST((SELECT COUNT(*) FROM Kategorie) AS VARCHAR);
PRINT '- Produkty: ' + CAST((SELECT COUNT(*) FROM Produkty) AS VARCHAR);
PRINT '- Klienci: ' + CAST((SELECT COUNT(*) FROM Klienci) AS VARCHAR);
PRINT '- Pracownicy: ' + CAST((SELECT COUNT(*) FROM Pracownicy) AS VARCHAR);
PRINT '- Zamówienia: ' + CAST((SELECT COUNT(*) FROM Zamowienia) AS VARCHAR);
PRINT '- Szczegóły zamówień: ' + CAST((SELECT COUNT(*) FROM SzczegolyZamowienia) AS VARCHAR);

-- Przykładowe zapytanie testowe
SELECT TOP 5
    z.ZamowienieID,
    k.Imie + ' ' + k.Nazwisko AS Klient,
    z.DataZamowienia,
    COUNT(sz.ProduktID) AS LiczbaProduktow,
    SUM(sz.Cena * sz.Ilosc) AS WartoscZamowienia
FROM Zamowienia z
INNER JOIN Klienci k ON z.KlientID = k.KlientID
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY z.ZamowienieID, k.Imie, k.Nazwisko, z.DataZamowienia
ORDER BY z.DataZamowienia DESC;
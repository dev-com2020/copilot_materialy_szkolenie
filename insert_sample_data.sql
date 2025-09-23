-- ========================================
-- DANE PRZYKŁADOWE - KURS T-SQL
-- ========================================

USE KursTSQL;
GO

-- ========================================
-- KATEGORIE
-- ========================================
INSERT INTO Kategorie (NazwaKategorii, Opis) VALUES
('Laptopy', 'Komputery przenośne różnych marek'),
('Smartfony', 'Telefony komórkowe z systemem Android i iOS'),
('Tablety', 'Urządzenia mobilne z ekranem dotykowym'),
('Akcesoria', 'Różne dodatki do urządzeń elektronicznych'),
('Gaming', 'Sprzęt dedykowany do gier komputerowych'),
('Audio/Video', 'Urządzenia do odtwarzania i nagrywania'),
('Oprogramowanie', 'Licencje i programy komputerowe');

-- ========================================
-- PRODUKTY
-- ========================================
INSERT INTO Produkty (Nazwa, KodProduktu, KategoriaID, Cena, StanMagazynowy, MinimalnyStanMagazynowy, MaxymalnyStanMagazynowy, Opis, TerminWaznosci) VALUES
-- Laptopy
('Laptop Dell XPS 13', 'DELL001', 1, 4299.00, 15, 3, 25, 'Ultrabook 13" z procesorem Intel Core i7', '2025-12-31'),
('MacBook Pro 14"', 'APPLE001', 1, 8999.00, 8, 2, 15, 'Laptop Apple z procesorem M2 Pro', '2025-12-31'),
('Laptop HP Pavilion', 'HP001', 1, 2899.00, 22, 5, 30, 'Laptop HP do codziennego użytku', '2025-12-31'),
('ThinkPad X1 Carbon', 'LENOVO001', 1, 5999.00, 12, 3, 20, 'Biznesowy laptop Lenovo', '2025-12-31'),
('ASUS ROG Strix', 'ASUS001', 1, 7299.00, 6, 2, 12, 'Laptop gamingowy ASUS ROG', '2025-12-31'),

-- Smartfony
('iPhone 14 Pro', 'IPHONE001', 2, 5199.00, 25, 10, 50, 'Najnowszy iPhone z aparatem 48MP', '2025-06-30'),
('Samsung Galaxy S23', 'SAMSUNG001', 2, 3999.00, 30, 15, 60, 'Flagowy smartfon Samsung', '2025-06-30'),
('Google Pixel 7', 'GOOGLE001', 2, 2999.00, 18, 8, 35, 'Smartfon Google z czystym Androidem', '2025-06-30'),
('OnePlus 11', 'ONEPLUS001', 2, 3299.00, 14, 5, 25, 'Smartfon OnePlus z szybkim ładowaniem', '2025-06-30'),
('Xiaomi 13 Pro', 'XIAOMI001', 2, 4199.00, 20, 8, 40, 'Flagowy smartfon Xiaomi', '2025-06-30'),

-- Tablety
('iPad Air 5', 'IPAD001', 3, 2899.00, 16, 5, 25, 'Tablet Apple z chipem M1', '2025-12-31'),
('Samsung Galaxy Tab S8', 'SAMSUNGTAB001', 3, 2599.00, 12, 4, 20, 'Tablet Samsung z rysikiem S Pen', '2025-12-31'),
('Microsoft Surface Pro 9', 'SURFACE001', 3, 4999.00, 8, 3, 15, 'Tablet 2w1 Microsoft Surface', '2025-12-31'),

-- Akcesoria
('Mysz Logitech MX Master 3', 'LOG001', 4, 399.00, 45, 15, 80, 'Bezprzewodowa mysz dla profesjonalistów', NULL),
('Klawiatura Mechanical RGB', 'KB001', 4, 599.00, 32, 10, 50, 'Mechaniczna klawiatura z podświetleniem', NULL),
('Słuchawki Sony WH-1000XM5', 'SONY001', 4, 1599.00, 28, 12, 45, 'Słuchawki z aktywną redukcją hałasu', '2024-12-31'),
('Powerbank 20000mAh', 'PWR001', 4, 199.00, 67, 20, 100, 'Przenośna bateria o dużej pojemności', '2025-03-31'),
('Ładowarka bezprzewodowa', 'CHG001', 4, 149.00, 89, 25, 120, 'Bezprzewodowa ładowarka Qi 15W', '2025-03-31'),

-- Gaming
('Konsola PlayStation 5', 'PS5001', 5, 2499.00, 5, 2, 10, 'Najnowsza konsola Sony PlayStation', '2025-12-31'),
('Xbox Series X', 'XBOX001', 5, 2299.00, 7, 2, 12, 'Konsola Microsoft Xbox Series X', '2025-12-31'),
('Pad Xbox Wireless', 'XBOXPAD001', 5, 299.00, 34, 15, 60, 'Bezprzewodowy kontroler Xbox', '2025-06-30'),
('Monitor Gaming 27" 144Hz', 'MON001', 5, 1899.00, 11, 4, 20, 'Monitor gamingowy 27 cali 144Hz', '2025-12-31'),

-- Audio/Video
('Słuchawki AirPods Pro', 'AIRPODS001', 6, 1199.00, 41, 20, 70, 'Bezprzewodowe słuchawki Apple', '2024-11-30'),
('Głośnik JBL Charge 5', 'JBL001', 6, 599.00, 38, 15, 60, 'Przenośny głośnik Bluetooth', '2025-01-31'),
('Kamera GoPro Hero 11', 'GOPRO001', 6, 2299.00, 13, 5, 25, 'Kamera akcji 5.3K', '2025-06-30'),

-- Oprogramowanie
('Microsoft Office 365', 'OFFICE001', 7, 299.00, 0, 0, 0, 'Licencja roczna Office 365', '2024-03-31'),
('Antywirus Norton 360', 'NORTON001', 7, 199.00, 0, 0, 0, 'Licencja roczna antywirusu', '2024-06-30'),
('Adobe Creative Suite', 'ADOBE001', 7, 899.00, 0, 0, 0, 'Licencja miesięczna Creative Cloud', '2024-01-31');

-- ========================================
-- KLIENCI
-- ========================================
INSERT INTO Klienci (Imie, Nazwisko, Email, Telefon, DataUrodzenia, Ulica, Miasto, KodPocztowy, Wojewodztwo, Status) VALUES
('Jan', 'Kowalski', 'jan.kowalski@email.com', '123456789', '1985-03-15', 'ul. Marszałkowska 1', 'Warszawa', '00-001', 'Mazowieckie', 'A'),
('Anna', 'Nowak', 'anna.nowak@gmail.com', '987654321', '1990-07-22', 'ul. Floriańska 5', 'Kraków', '31-021', 'Małopolskie', 'A'),
('Piotr', 'Wiśniewski', 'p.wisniewski@outlook.com', '555666777', '1988-12-10', 'ul. Długa 15', 'Gdańsk', '80-831', 'Pomorskie', 'A'),
('Magdalena', 'Wójcik', 'magda.wojcik@yahoo.com', NULL, '1992-05-18', 'ul. Piotrkowska 100', 'Łódź', '90-001', 'Łódzkie', 'A'),
('Tomasz', 'Kowalczyk', 'tomasz.k@interia.pl', '444555666', '1975-11-30', 'ul. Św. Marcin 20', 'Poznań', '61-806', 'Wielkopolskie', 'A'),
('Katarzyna', 'Lewandowska', 'kasia.lew@gmail.com', '333444555', '1987-09-14', 'ul. Świdnicka 25', 'Wrocław', '50-068', 'Dolnośląskie', 'A'),
('Michał', 'Dąbrowski', 'michal.dabrowski@o2.pl', '222333444', '1993-02-28', 'ul. 3 Maja 30', 'Katowice', '40-096', 'Śląskie', 'A'),
('Joanna', 'Zielińska', NULL, '111222333', '1989-08-07', 'ul. Kopernika 12', 'Lublin', '20-040', 'Lubelskie', 'A'),
('Paweł', 'Szymański', 'pawel.szymanski@wp.pl', '999888777', '1982-01-20', 'ul. Zamkowa 8', 'Olsztyn', '10-117', 'Warmińsko-Mazurskie', 'A'),
('Agnieszka', 'Woźniak', 'a.wozniak@gmail.com', NULL, '1991-06-12', 'ul. Krakowska 45', 'Rzeszów', '35-111', 'Podkarpackie', 'A'),
('Robert', 'Kozłowski', 'robert.kozlowski@gmail.com', '777888999', '1986-04-03', 'ul. Piłsudskiego 18', 'Białystok', '15-281', 'Podlaskie', 'A'),
('Monika', 'Jankowska', 'monika.jankowska@interia.pl', '666777888', '1994-10-25', 'ul. Chrobrego 22', 'Szczecin', '70-560', 'Zachodniopomorskie', 'A'),
('Łukasz', 'Mazur', 'lukasz.mazur@onet.pl', NULL, '1983-07-16', 'ul. Słowackiego 7', 'Kielce', '25-323', 'Świętokrzyskie', 'N'),
('Aleksandra', 'Król', 'ola.krol@yahoo.com', '555777999', '1990-12-05', 'ul. Grunwaldzka 33', 'Gdynia', '81-372', 'Pomorskie', 'A'),
('Marcin', 'Pawłowski', 'marcin.pawlowski@gmail.com', '444666888', '1981-03-29', 'ul. Mickiewicza 11', 'Toruń', '87-100', 'Kujawsko-Pomorskie', 'A');

-- ========================================
-- ZAMÓWIENIA
-- ========================================
INSERT INTO Zamowienia (KlientID, DataZamowienia, Status, WartoscZamowienia, SposobPlatnosci, AdresDostawy) VALUES
-- Zamówienia z różnych okresów czasowych
(1, '2024-01-15 10:30:00', 'Dostarczone', 4299.00, 'Karta płatnicza', 'ul. Marszałkowska 1, Warszawa'),
(2, '2024-01-18 14:22:00', 'Dostarczone', 5199.00, 'Przelew', 'ul. Floriańska 5, Kraków'),
(3, '2024-01-22 09:15:00', 'Dostarczone', 1198.00, 'Karta płatnicza', 'ul. Długa 15, Gdańsk'),
(1, '2024-02-05 16:45:00', 'Dostarczone', 599.00, 'BLIK', 'ul. Marszałkowska 1, Warszawa'),
(4, '2024-02-10 11:30:00', 'Dostarczone', 3999.00, 'Przelew', 'ul. Piotrkowska 100, Łódź'),
(5, '2024-02-14 13:20:00', 'Dostarczone', 2499.00, 'Karta płatnicza', 'ul. Św. Marcin 20, Poznań'),
(6, '2024-02-18 15:10:00', 'Dostarczone', 948.00, 'PayPal', 'ul. Świdnicka 25, Wrocław'),
(2, '2024-03-02 10:00:00', 'Dostarczone', 2899.00, 'Przelew', 'ul. Floriańska 5, Kraków'),
(7, '2024-03-05 12:15:00', 'Dostarczone', 3299.00, 'Karta płatnicza', 'ul. 3 Maja 30, Katowice'),
(3, '2024-03-08 14:30:00', 'Dostarczone', 798.00, 'BLIK', 'ul. Długa 15, Gdańsk'),
(8, '2024-03-12 16:20:00', 'Dostarczone', 4199.00, 'Przelew', 'ul. Kopernika 12, Lublin'),
(9, '2024-03-15 09:45:00', 'Dostarczone', 1899.00, 'Karta płatnicza', 'ul. Zamkowa 8, Olsztyn'),
(10, '2024-03-20 11:10:00', 'Dostarczone', 5999.00, 'Przelew', 'ul. Krakowska 45, Rzeszów'),
(11, '2024-03-25 13:30:00', 'Dostarczone', 2599.00, 'Karta płatnicza', 'ul. Piłsudskiego 18, Białystok'),
(1, '2024-04-02 15:45:00', 'Dostarczone', 1599.00, 'BLIK', 'ul. Marszałkowska 1, Warszawa'),
(12, '2024-04-05 10:20:00', 'Dostarczone', 4999.00, 'Przelew', 'ul. Chrobrego 22, Szczecin'),
(14, '2024-04-08 12:00:00', 'Dostarczone', 1598.00, 'Karta płatnicza', 'ul. Grunwaldzka 33, Gdynia'),
(15, '2024-04-12 14:15:00', 'Dostarczone', 7299.00, 'Przelew', 'ul. Mickiewicza 11, Toruń'),
(2, '2024-04-18 16:30:00', 'W realizacji', 2299.00, 'Karta płatnicza', 'ul. Floriańska 5, Kraków'),
(5, '2024-04-22 11:45:00', 'W realizacji', 898.00, 'PayPal', 'ul. Św. Marcin 20, Poznań'),
(6, '2024-04-25 13:20:00', 'Wysłane', 348.00, 'BLIK', 'ul. Świdnicka 25, Wrocław'),
(3, '2024-04-28 15:10:00', 'Nowe', 1199.00, 'Karta płatnicza', 'ul. Długa 15, Gdańsk'),
(7, '2024-05-02 09:30:00', 'Nowe', 8999.00, 'Przelew', 'ul. 3 Maja 30, Katowice'),
(1, '2024-05-05 11:20:00', 'Anulowane', 199.00, 'BLIK', 'ul. Marszałkowska 1, Warszawa'),
(10, '2024-05-08 14:40:00', 'W realizacji', 2898.00, 'Karta płatnicza', 'ul. Krakowska 45, Rzeszów');

-- ========================================
-- SZCZEGÓŁY ZAMÓWIEŃ
-- ========================================

-- Zamówienie 1 (Jan Kowalski) - Laptop Dell
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(1, 1, 1, 4299.00, 0);

-- Zamówienie 2 (Anna Nowak) - iPhone 14 Pro
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(2, 6, 1, 5199.00, 0);

-- Zamówienie 3 (Piotr Wiśniewski) - Słuchawki Sony + Powerbank
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(3, 16, 1, 1599.00, 0),
(3, 17, 1, 199.00, 0);

-- Zamówienie 4 (Jan Kowalski) - Klawiatura
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(4, 15, 1, 599.00, 0);

-- Zamówienie 5 (Magdalena Wójcik) - Samsung Galaxy S23
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(5, 7, 1, 3999.00, 0);

-- Zamówienie 6 (Tomasz Kowalczyk) - PlayStation 5
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(6, 20, 1, 2499.00, 0);

-- Zamówienie 7 (Katarzyna Lewandowska) - Mysz + Ładowarka
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(7, 14, 1, 399.00, 0),
(7, 18, 1, 149.00, 0),
(7, 14, 1, 399.00, 5); -- druga mysz z rabatem

-- Zamówienie 8 (Anna Nowak) - iPad Air 5
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(8, 11, 1, 2899.00, 0);

-- Zamówienie 9 (Michał Dąbrowski) - OnePlus 11
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(9, 9, 1, 3299.00, 0);

-- Zamówienie 10 (Piotr Wiśniewski) - Głośnik + Pad Xbox
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(10, 25, 1, 599.00, 0),
(10, 22, 1, 299.00, 0);

-- Zamówienie 11 (Joanna Zielińska) - Xiaomi 13 Pro
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(11, 10, 1, 4199.00, 0);

-- Zamówienie 12 (Paweł Szymański) - Monitor Gaming
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(12, 23, 1, 1899.00, 0);

-- Zamówienie 13 (Agnieszka Woźniak) - ThinkPad X1
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(13, 4, 1, 5999.00, 0);

-- Zamówienie 14 (Robert Kozłowski) - Samsung Galaxy Tab S8
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(14, 12, 1, 2599.00, 0);

-- Zamówienie 15 (Jan Kowalski) - Słuchawki Sony
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(15, 16, 1, 1599.00, 0);

-- Zamówienie 16 (Monika Jankowska) - Surface Pro 9
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(16, 13, 1, 4999.00, 0);

-- Zamówienie 17 (Aleksandra Król) - AirPods Pro + JBL
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(17, 24, 1, 1199.00, 0),
(17, 25, 1, 599.00, 0);

-- Zamówienie 18 (Marcin Pawłowski) - ASUS ROG
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(18, 5, 1, 7299.00, 0);

-- Zamówienie 19 (Anna Nowak) - Xbox Series X
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(19, 21, 1, 2299.00, 0);

-- Zamówienie 20 (Tomasz Kowalczyk) - Adobe + Office
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(20, 28, 1, 899.00, 0),
(20, 26, 1, 299.00, 0);

-- Zamówienie 21 (Katarzyna Lewandowska) - Powerbank + Ładowarka
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(21, 17, 1, 199.00, 0),
(21, 18, 1, 149.00, 0);

-- Zamówienie 22 (Piotr Wiśniewski) - AirPods Pro
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(22, 24, 1, 1199.00, 0);

-- Zamówienie 23 (Michał Dąbrowski) - MacBook Pro
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(23, 2, 1, 8999.00, 0);

-- Zamówienie 24 (Jan Kowalski) - Norton (anulowane)
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(24, 27, 1, 199.00, 0);

-- Zamówienie 25 (Agnieszka Woźniak) - HP Pavilion + Google Pixel
INSERT INTO SzczegółyZamowienia (ZamowienieID, ProduktID, Ilosc, CenaJednostkowa, Rabat) VALUES
(25, 3, 1, 2899.00, 0),
(25, 8, 1, 2999.00, 10); -- z rabatem

-- ========================================
-- DOSTAWCY
-- ========================================
INSERT INTO Dostawcy (NazwaFirmy, KontaktOsoba, Email, Telefon, Adres, Miasto, DataWspółpracy) VALUES
('Tech Distribution', 'Marek Nowacki', 'marek@techdist.pl', '+48 22 123 4567', 'ul. Technologiczna 15', 'Warszawa', '2020-01-15'),
('Global Electronics', 'Anna Schmidt', 'a.schmidt@globalelec.com', '+48 12 987 6543', 'ul. Przemysłowa 8', 'Kraków', '2019-06-20'),
('Apple Authorized Distributor', 'John Smith', 'j.smith@appledist.pl', '+48 61 555 0123', 'ul. Poznańska 22', 'Poznań', '2018-03-10'),
('Gaming Gear Sp. z o.o.', 'Piotr Kowalski', 'pkowalski@gaminggear.pl', '+48 71 444 7788', 'ul. Gamingowa 5', 'Wrocław', '2021-11-05'),
('Software Solutions', 'Maria Zielińska', 'm.zielinska@softsol.pl', '+48 58 333 2211', 'ul. Oprogramowania 12', 'Gdańsk', '2020-08-18');

-- ========================================
-- RELACJE PRODUKTY-DOSTAWCY
-- ========================================
INSERT INTO Produkty_Dostawcy (ProduktID, DostawcaID, CenaZakupu, MinimalnaIlosc, CzasDostawy) VALUES
-- Tech Distribution
(1, 1, 3500.00, 5, 7),   -- Dell XPS
(3, 1, 2300.00, 10, 5),  -- HP Pavilion
(4, 1, 4800.00, 3, 10),  -- ThinkPad

-- Global Electronics
(6, 2, 4200.00, 10, 14), -- iPhone 14
(7, 2, 3200.00, 15, 10), -- Samsung Galaxy
(10, 2, 3400.00, 8, 12), -- Xiaomi 13 Pro

-- Apple Authorized
(2, 3, 7200.00, 5, 21),  -- MacBook Pro
(6, 3, 4100.00, 12, 14), -- iPhone 14
(11, 3, 2300.00, 8, 14), -- iPad Air
(24, 3, 950.00, 20, 7),  -- AirPods Pro

-- Gaming Gear
(5, 4, 5800.00, 3, 14),  -- ASUS ROG
(20, 4, 2000.00, 5, 7),  -- PS5
(21, 4, 1850.00, 5, 7),  -- Xbox Series X
(22, 4, 240.00, 15, 3),  -- Xbox Pad
(23, 4, 1520.00, 6, 10), -- Monitor Gaming

-- Software Solutions
(26, 5, 240.00, 100, 1), -- Office 365
(27, 5, 160.00, 100, 1), -- Norton
(28, 5, 720.00, 50, 1);  -- Adobe Creative

-- Aktualizacja wartości zamówień na podstawie szczegółów
UPDATE z SET WartoscZamowienia = (
    SELECT SUM(sz.Ilosc * sz.CenaJednostkowa * (1 - sz.Rabat/100))
    FROM SzczegółyZamowienia sz 
    WHERE sz.ZamowienieID = z.ZamowienieID
)
FROM Zamowienia z;

-- Aktualizacja stanów magazynowych po "sprzedaży"
UPDATE p SET StanMagazynowy = p.StanMagazynowy - sprzedane.Ilosc
FROM Produkty p
JOIN (
    SELECT sz.ProduktID, SUM(sz.Ilosc) as Ilosc
    FROM SzczegółyZamowienia sz
    JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.Status IN ('Dostarczone', 'W realizacji', 'Wysłane')
    GROUP BY sz.ProduktID
) sprzedane ON p.ProduktID = sprzedane.ProduktID;

PRINT '=== DANE ZOSTAŁY ZAŁADOWANE POMYŚLNIE ===';
PRINT '';
PRINT 'Statystyki bazy danych:';
PRINT '- Kategorie: ' + CAST((SELECT COUNT(*) FROM Kategorie) AS VARCHAR);
PRINT '- Produkty: ' + CAST((SELECT COUNT(*) FROM Produkty) AS VARCHAR);  
PRINT '- Klienci: ' + CAST((SELECT COUNT(*) FROM Klienci) AS VARCHAR);
PRINT '- Zamówienia: ' + CAST((SELECT COUNT(*) FROM Zamowienia) AS VARCHAR);
PRINT '- Szczegóły zamówień: ' + CAST((SELECT COUNT(*) FROM SzczegółyZamowienia) AS VARCHAR);
PRINT '- Dostawcy: ' + CAST((SELECT COUNT(*) FROM Dostawcy) AS VARCHAR);
PRINT '';
PRINT 'Baza danych jest gotowa do ćwiczeń!';
PRINT 'Możesz teraz uruchomić przykładowe zapytania z pliku cwiczenia_tsql.md';
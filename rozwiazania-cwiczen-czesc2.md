# Rozwiązania ćwiczeń T-SQL - Część 2

## Rozdział 3: CASE i DISTINCT (cd.)

### Rozwiązania 3.3 - Złożone zapytania

```sql
-- 1. Top 5 kategorii z klasyfikacją dywersyfikacji
SELECT TOP 5 
    k.NazwaKategorii,
    COUNT(DISTINCT p.DostawcaID) AS LiczbaDostawcow,
    CASE 
        WHEN COUNT(DISTINCT p.DostawcaID) > 5 THEN 'Zdywersyfikowana'
        ELSE 'Skoncentrowana'
    END AS TypDywersyfikacji
FROM Kategorie k
INNER JOIN Produkty p ON k.KategoriaID = p.KategoriaID
GROUP BY k.KategoriaID, k.NazwaKategorii
ORDER BY COUNT(DISTINCT p.DostawcaID) DESC;

-- 2. Raport pracowników z poziomem wynagrodzenia
WITH DepartmentStats AS (
    SELECT 
        DepartamentID,
        AVG(Wynagrodzenie) AS SredniaDepartamentu,
        COUNT(*) AS LiczbaPracownikow
    FROM Pracownicy
    GROUP BY DepartamentID
    HAVING COUNT(*) > 5
)
SELECT 
    p.*,
    ds.SredniaDepartamentu,
    CASE 
        WHEN p.Wynagrodzenie < 3000 THEN 'Niskie'
        WHEN p.Wynagrodzenie BETWEEN 3000 AND 6000 THEN 'Średnie'
        ELSE 'Wysokie'
    END AS PoziomWynagrodzenia
FROM Pracownicy p
INNER JOIN DepartmentStats ds ON p.DepartamentID = ds.DepartamentID
ORDER BY ds.SredniaDepartamentu DESC, p.Wynagrodzenie DESC;

-- 3. Analiza zamówień kompleksowa
SELECT TOP 10
    CAST(z.DataZamowienia AS DATE) AS Dzien,
    COUNT(DISTINCT z.ZamowienieID) AS LiczbaZamowien,
    COUNT(DISTINCT sz.ProduktID) AS UnikalneProdukt,
    SUM(sz.Cena * sz.Ilosc) AS Wartosc,
    CASE 
        WHEN SUM(sz.Cena * sz.Ilosc) > 50000 THEN 'Świetny'
        WHEN SUM(sz.Cena * sz.Ilosc) > 20000 THEN 'Dobry'
        ELSE 'Słaby'
    END AS OcenaDnia
FROM Zamowienia z
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY CAST(z.DataZamowienia AS DATE)
ORDER BY SUM(sz.Cena * sz.Ilosc) DESC;

-- 4. Ranking produktów w kategoriach
WITH ProductRanking AS (
    SELECT 
        p.*,
        k.NazwaKategorii,
        COUNT(DISTINCT sz.ZamowienieID) AS LiczbaZamowien,
        CASE 
            WHEN p.StanMagazynowy = 0 THEN 'Niedostępny'
            WHEN p.StanMagazynowy < 10 THEN 'Ograniczony'
            ELSE 'Dostępny'
        END AS StatusDostepnosci,
        RANK() OVER (PARTITION BY p.KategoriaID ORDER BY COUNT(DISTINCT sz.ZamowienieID) DESC) AS RankingWKategorii
    FROM Produkty p
    INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
    LEFT JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    GROUP BY p.ProduktID, p.NazwaProduktu, p.Cena, p.StanMagazynowy, p.KategoriaID, k.NazwaKategorii
)
SELECT * FROM ProductRanking
WHERE RankingWKategorii <= 3
ORDER BY NazwaKategorii, RankingWKategorii;

-- 5. Dashboard kierowniczy
WITH DailySales AS (
    SELECT 
        CAST(z.DataZamowienia AS DATE) AS Data,
        COUNT(DISTINCT z.KlientID) AS UnikalniKlienci,
        COUNT(DISTINCT sz.ProduktID) AS UnikalneProdukt,
        SUM(sz.Cena * sz.Ilosc) AS Sprzedaz
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY CAST(z.DataZamowienia AS DATE)
)
SELECT TOP 10
    Data,
    Sprzedaz,
    UnikalniKlienci,
    UnikalneProdukt,
    CASE 
        WHEN Sprzedaz > (SELECT AVG(Sprzedaz) * 1.5 FROM DailySales) THEN 'Świetny'
        WHEN Sprzedaz > (SELECT AVG(Sprzedaz) FROM DailySales) THEN 'Dobry'
        ELSE 'Słaby'
    END AS KlasyfikacjaDnia
FROM DailySales
ORDER BY Sprzedaz DESC;
```

## Rozdział 4: Funkcje daty i czasu

### Rozwiązania 4.1 - Podstawowe operacje na datach

```sql
-- 1. Wiek pracowników
SELECT 
    Imie,
    Nazwisko,
    DataUrodzenia,
    DATEDIFF(YEAR, DataUrodzenia, GETDATE()) AS WiekLat,
    DATEDIFF(MONTH, DataUrodzenia, GETDATE()) % 12 AS Miesiecy,
    DATEDIFF(DAY, DATEADD(MONTH, DATEDIFF(MONTH, DataUrodzenia, GETDATE()), DataUrodzenia), GETDATE()) AS Dni
FROM Pracownicy;

-- 2. Dni od zamówienia
SELECT 
    ZamowienieID,
    DataZamowienia,
    DATEDIFF(DAY, DataZamowienia, GETDATE()) AS DniOdZamowienia
FROM Zamowienia
ORDER BY DataZamowienia DESC;

-- 3. Dzień tygodnia najczęstszych zamówień
SELECT 
    DATENAME(WEEKDAY, DataZamowienia) AS DzienTygodnia,
    COUNT(*) AS LiczbaZamowien
FROM Zamowienia
GROUP BY DATENAME(WEEKDAY, DataZamowienia), DATEPART(WEEKDAY, DataZamowienia)
ORDER BY COUNT(*) DESC;

-- 4. Rocznice w bieżącym miesiącu
SELECT 
    Imie,
    Nazwisko,
    DataZatrudnienia,
    DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) AS LatPracy
FROM Pracownicy
WHERE MONTH(DataZatrudnienia) = MONTH(GETDATE());

-- 5. Zamówienia z ostatniego piątku miesiąca
WITH LastFridays AS (
    SELECT 
        EOMONTH(DATEADD(MONTH, -1, GETDATE())) AS KoniecMiesiaca
)
SELECT z.*
FROM Zamowienia z
CROSS JOIN LastFridays lf
WHERE CAST(z.DataZamowienia AS DATE) = DATEADD(DAY, 
    CASE 
        WHEN DATEPART(WEEKDAY, lf.KoniecMiesiaca) >= 6 
        THEN -(DATEPART(WEEKDAY, lf.KoniecMiesiaca) - 6)
        ELSE -(DATEPART(WEEKDAY, lf.KoniecMiesiaca) + 1)
    END, 
    lf.KoniecMiesiaca);
```

### Rozwiązania 4.2 - Arytmetyka dat

```sql
-- 1. Przewidywana data dostawy (3 dni robocze)
SELECT 
    ZamowienieID,
    DataZamowienia,
    CASE 
        WHEN DATEPART(WEEKDAY, DataZamowienia) = 4 THEN DATEADD(DAY, 5, DataZamowienia) -- środa
        WHEN DATEPART(WEEKDAY, DataZamowienia) = 5 THEN DATEADD(DAY, 5, DataZamowienia) -- czwartek
        WHEN DATEPART(WEEKDAY, DataZamowienia) = 6 THEN DATEADD(DAY, 5, DataZamowienia) -- piątek
        ELSE DATEADD(DAY, 3, DataZamowienia)
    END AS PrzewidywanaDataDostawy
FROM Zamowienia;

-- 2. Pracownicy z dodatkowym urlopem (>5 lat)
SELECT 
    *,
    DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) AS LataPracy,
    CASE 
        WHEN DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) > 5 THEN 'Tak'
        ELSE 'Nie'
    END AS DodatkowyUrlop
FROM Pracownicy
WHERE DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) > 5;

-- 3. Produkty niezamawiane >90 dni
SELECT p.*
FROM Produkty p
WHERE NOT EXISTS (
    SELECT 1 
    FROM SzczegolyZamowienia sz
    INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE sz.ProduktID = p.ProduktID 
        AND z.DataZamowienia >= DATEADD(DAY, -90, GETDATE())
);

-- 4. Czas realizacji zamówień
SELECT 
    ZamowienieID,
    DataZamowienia,
    DataRealizacji,
    DATEDIFF(DAY, DataZamowienia, DataRealizacji) AS DniRealizacji,
    DATEDIFF(HOUR, DataZamowienia, DataRealizacji) AS GodzinyRealizacji
FROM Zamowienia
WHERE DataRealizacji IS NOT NULL;

-- 5. Prognoza wyczerpania zapasów
WITH SalesRate AS (
    SELECT 
        p.ProduktID,
        p.NazwaProduktu,
        p.StanMagazynowy,
        AVG(CAST(sz.Ilosc AS FLOAT)) AS SredniaSprzedazDzienna
    FROM Produkty p
    INNER JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia >= DATEADD(DAY, -30, GETDATE())
    GROUP BY p.ProduktID, p.NazwaProduktu, p.StanMagazynowy
)
SELECT 
    *,
    CASE 
        WHEN SredniaSprzedazDzienna > 0 
        THEN DATEADD(DAY, CAST(StanMagazynowy / SredniaSprzedazDzienna AS INT), GETDATE())
        ELSE NULL
    END AS PrognozowanaDataWyczerpania
FROM SalesRate
WHERE StanMagazynowy > 0 AND SredniaSprzedazDzienna > 0
ORDER BY StanMagazynowy / SredniaSprzedazDzienna;
```

### Rozwiązania 4.3 - Formatowanie i grupowanie dat

```sql
-- 1. Raport miesięczny
SELECT 
    FORMAT(DataZamowienia, 'MMMM yyyy', 'pl-PL') AS Miesiac,
    FORMAT(SUM(sz.Cena * sz.Ilosc), 'C', 'pl-PL') AS Sprzedaz
FROM Zamowienia z
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY YEAR(DataZamowienia), MONTH(DataZamowienia), FORMAT(DataZamowienia, 'MMMM yyyy', 'pl-PL')
ORDER BY YEAR(DataZamowienia), MONTH(DataZamowienia);

-- 2. Zamówienia po kwartałach z trendem
WITH QuarterlySales AS (
    SELECT 
        YEAR(DataZamowienia) AS Rok,
        DATEPART(QUARTER, DataZamowienia) AS Kwartal,
        SUM(sz.Cena * sz.Ilosc) AS Sprzedaz,
        LAG(SUM(sz.Cena * sz.Ilosc)) OVER (ORDER BY YEAR(DataZamowienia), DATEPART(QUARTER, DataZamowienia)) AS PoprzedniaSprzedaz
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY YEAR(DataZamowienia), DATEPART(QUARTER, DataZamowienia)
)
SELECT 
    CONCAT('Q', Kwartal, ' ', Rok) AS Okres,
    Sprzedaz,
    CASE 
        WHEN PoprzedniaSprzedaz IS NULL THEN 'Brak danych'
        WHEN Sprzedaz > PoprzedniaSprzedaz THEN 'Rosnący'
        WHEN Sprzedaz < PoprzedniaSprzedaz THEN 'Malejący'
        ELSE 'Stabilny'
    END AS Trend
FROM QuarterlySales;

-- 3. Analiza po dniach tygodnia i godzinach
SELECT 
    DATENAME(WEEKDAY, DataZamowienia) AS DzienTygodnia,
    DATEPART(HOUR, DataZamowienia) AS Godzina,
    COUNT(*) AS LiczbaZamowien
FROM Zamowienia
GROUP BY DATENAME(WEEKDAY, DataZamowienia), DATEPART(WEEKDAY, DataZamowienia), DATEPART(HOUR, DataZamowienia)
ORDER BY DATEPART(WEEKDAY, DataZamowienia), DATEPART(HOUR, DataZamowienia);

-- 4. Imieniny pracowników
SELECT 
    Imie,
    Nazwisko,
    DataUrodzenia,
    DATEFROMPARTS(YEAR(GETDATE()), MONTH(DataUrodzenia), DAY(DataUrodzenia)) AS ImieninyWTymRoku,
    DATENAME(WEEKDAY, DATEFROMPARTS(YEAR(GETDATE()), MONTH(DataUrodzenia), DAY(DataUrodzenia))) AS DzienTygodnia
FROM Pracownicy
WHERE MONTH(DataUrodzenia) = MONTH(DATEADD(MONTH, 1, GETDATE()));

-- 5. Lata przestępne
SELECT DISTINCT 
    YEAR(DataZamowienia) AS Rok,
    CASE 
        WHEN (YEAR(DataZamowienia) % 4 = 0 AND YEAR(DataZamowienia) % 100 != 0) 
            OR (YEAR(DataZamowienia) % 400 = 0)
        THEN 'Tak'
        ELSE 'Nie'
    END AS RokPrzestepny
FROM Zamowienia
ORDER BY Rok;
```

### Rozwiązania 4.4 - Zaawansowane operacje

```sql
-- 1. Analiza sezonowości rok do roku
WITH MonthlySales AS (
    SELECT 
        YEAR(DataZamowienia) AS Rok,
        MONTH(DataZamowienia) AS Miesiac,
        SUM(sz.Cena * sz.Ilosc) AS Sprzedaz
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY YEAR(DataZamowienia), MONTH(DataZamowienia)
)
SELECT 
    m1.Miesiac,
    m1.Sprzedaz AS SprzedazRokBiezacy,
    m2.Sprzedaz AS SprzedazRokPoprzedni,
    FORMAT((m1.Sprzedaz - m2.Sprzedaz) / m2.Sprzedaz, 'P') AS ZmianaProcent
FROM MonthlySales m1
LEFT JOIN MonthlySales m2 ON m1.Miesiac = m2.Miesiac AND m1.Rok = m2.Rok + 1
WHERE m1.Rok = YEAR(GETDATE())
ORDER BY m1.Miesiac;

-- 2. Średni czas między zamówieniami klienta
WITH OrderGaps AS (
    SELECT 
        KlientID,
        DataZamowienia,
        LAG(DataZamowienia) OVER (PARTITION BY KlientID ORDER BY DataZamowienia) AS PoprzednieZamowienie
    FROM Zamowienia
)
SELECT 
    k.Imie + ' ' + k.Nazwisko AS Klient,
    AVG(DATEDIFF(DAY, PoprzednieZamowienie, DataZamowienia)) AS SredniCzasMiedzyZamowieniami
FROM OrderGaps og
INNER JOIN Klienci k ON og.KlientID = k.KlientID
WHERE PoprzednieZamowienie IS NOT NULL
GROUP BY og.KlientID, k.Imie, k.Nazwisko
HAVING COUNT(*) > 2;

-- 3. Zamówienia poza godzinami pracy
SELECT 
    *,
    DATENAME(WEEKDAY, DataZamowienia) AS DzienTygodnia,
    DATEPART(HOUR, DataZamowienia) AS Godzina
FROM Zamowienia
WHERE 
    (DATEPART(WEEKDAY, DataZamowienia) BETWEEN 2 AND 6 
        AND (DATEPART(HOUR, DataZamowienia) < 8 OR DATEPART(HOUR, DataZamowienia) >= 17))
    OR DATEPART(WEEKDAY, DataZamowienia) IN (1, 7);

-- 4. Kalendarz fiskalny
SELECT 
    ZamowienieID,
    DataZamowienia,
    CASE 
        WHEN MONTH(DataZamowienia) IN (1,2,3) THEN CONCAT('Q1 ', YEAR(DataZamowienia))
        WHEN MONTH(DataZamowienia) IN (4,5,6) THEN CONCAT('Q2 ', YEAR(DataZamowienia))
        WHEN MONTH(DataZamowienia) IN (7,8,9) THEN CONCAT('Q3 ', YEAR(DataZamowienia))
        ELSE CONCAT('Q4 ', YEAR(DataZamowienia))
    END AS OkresFiskalny
FROM Zamowienia;

-- 5. Analiza kohortowa
WITH FirstPurchase AS (
    SELECT 
        KlientID,
        MIN(DataZamowienia) AS PierwszeZamowienie,
        FORMAT(MIN(DataZamowienia), 'yyyy-MM') AS KohortaMiesieczna
    FROM Zamowienia
    GROUP BY KlientID
),
CohortAnalysis AS (
    SELECT 
        fp.KohortaMiesieczna,
        DATEDIFF(MONTH, fp.PierwszeZamowienie, z.DataZamowienia) AS MiesiacOdPierwszegoZakupu,
        COUNT(DISTINCT z.KlientID) AS AktywniKlienci
    FROM FirstPurchase fp
    INNER JOIN Zamowienia z ON fp.KlientID = z.KlientID
    GROUP BY fp.KohortaMiesieczna, DATEDIFF(MONTH, fp.PierwszeZamowienie, z.DataZamowienia)
)
SELECT * FROM CohortAnalysis
PIVOT (
    MAX(AktywniKlienci) 
    FOR MiesiacOdPierwszegoZakupu IN ([0], [1], [2], [3], [4], [5], [6])
) AS PivotTable
ORDER BY KohortaMiesieczna;
```

## Rozdział 5: Funkcje tekstowe

### Rozwiązania 5.1 - Podstawowe operacje tekstowe

```sql
-- 1. Inicjały pracowników
SELECT 
    Imie,
    Nazwisko,
    LEFT(Imie, 1) + '.' + LEFT(Nazwisko, 1) + '.' AS Inicjaly
FROM Pracownicy;

-- 2. Formatowanie telefonów
SELECT 
    Telefon,
    CASE 
        WHEN LEN(REPLACE(Telefon, '-', '')) = 9 
        THEN STUFF(STUFF(REPLACE(Telefon, '-', ''), 4, 0, '-'), 8, 0, '-')
        ELSE Telefon
    END AS TelefonSformatowany
FROM Klienci
WHERE Telefon IS NOT NULL;

-- 3. Nazwa użytkownika z emaila
SELECT 
    Email,
    LEFT(Email, CHARINDEX('@', Email) - 1) AS NazwaUzytkownika
FROM Klienci
WHERE Email IS NOT NULL;

-- 4. Skrócone nazwy produktów
SELECT 
    NazwaProduktu,
    CASE 
        WHEN LEN(NazwaProduktu) > 20 
        THEN LEFT(NazwaProduktu, 17) + '...'
        ELSE NazwaProduktu
    END AS NazwaSkrocona
FROM Produkty;

-- 5. Kody pocztowe bez spacji
SELECT 
    KodPocztowy,
    REPLACE(REPLACE(REPLACE(KodPocztowy, ' ', ''), '-', ''), '.', '') AS KodBezSpacji
FROM Adresy;
```

### Rozwiązania 5.2 - Wyszukiwanie i zamiana

```sql
-- 1. Produkty z błędnymi cenami
SELECT * FROM Produkty
WHERE PATINDEX('%[^0-9.,]%', CAST(Cena AS VARCHAR)) > 0;

-- 2. Zamiana "str." na "strona"
UPDATE Produkty
SET Opis = REPLACE(Opis, 'str.', 'strona')
WHERE Opis LIKE '%str.%';

-- Tylko SELECT do sprawdzenia:
SELECT 
    Opis AS OpisOryginalny,
    REPLACE(Opis, 'str.', 'strona') AS OpisPoprawiony
FROM Produkty
WHERE Opis LIKE '%str.%';

-- 3. Wyodrębnienie numeru domu
SELECT 
    Adres,
    CASE 
        WHEN PATINDEX('%[0-9]%', Adres) > 0
        THEN SUBSTRING(Adres, 
            PATINDEX('%[0-9]%', Adres), 
            PATINDEX('%[^0-9]%', SUBSTRING(Adres, PATINDEX('%[0-9]%', Adres), LEN(Adres))) - 1)
        ELSE 'Brak numeru'
    END AS NumerDomu
FROM Adresy;

-- 4. Maskowanie telefonów
SELECT 
    Telefon,
    LEFT(Telefon, 3) + '-***-' + RIGHT(Telefon, 3) AS TelefonZamaskowany
FROM Klienci
WHERE Telefon IS NOT NULL AND LEN(REPLACE(Telefon, '-', '')) >= 9;

-- 5. Poprawne kody pocztowe
SELECT 
    KodPocztowy,
    CASE 
        WHEN KodPocztowy LIKE '[0-9][0-9]-[0-9][0-9][0-9]' THEN 'Poprawny'
        ELSE 'Niepoprawny'
    END AS StatusKodu
FROM Adresy
WHERE KodPocztowy NOT LIKE '[0-9][0-9]-[0-9][0-9][0-9]';
```

### Rozwiązania 5.3 - Łączenie i formatowanie

```sql
-- 1. Pełne adresy
SELECT 
    CONCAT_WS(', ', 
        Ulica, 
        CONCAT(KodPocztowy, ' ', Miasto), 
        Kraj
    ) AS PelnyAdres
FROM Adresy;

-- 2. Kody SKU
SELECT 
    p.NazwaProduktu,
    UPPER(LEFT(k.NazwaKategorii, 3)) + CAST(p.ProduktID AS VARCHAR) AS SKU
FROM Produkty p
INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID;

-- 3. Formatowanie kwot
SELECT 
    NazwaProduktu,
    Cena,
    FORMAT(Cena, 'C', 'pl-PL') AS CenaSformatowana
FROM Produkty;

-- 4. Lista produktów w zamówieniu
SELECT 
    z.ZamowienieID,
    STRING_AGG(p.NazwaProduktu, ', ') WITHIN GROUP (ORDER BY p.NazwaProduktu) AS ListaProduktow
FROM Zamowienia z
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
INNER JOIN Produkty p ON sz.ProduktID = p.ProduktID
GROUP BY z.ZamowienieID;

-- 5. URL z nazw produktów
SELECT 
    NazwaProduktu,
    LOWER(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
        NazwaProduktu,
        ' ', '-'),
        'ą', 'a'),
        'ę', 'e'),
        'ó', 'o'),
        'ł', 'l')
    ) AS URLPrzyjazny
FROM Produkty;
```

### Rozwiązania 5.4 - Zaawansowane operacje tekstowe

```sql
-- 1. Walidacja NIP
SELECT 
    NIP,
    CASE 
        WHEN LEN(REPLACE(REPLACE(NIP, '-', ''), ' ', '')) = 10 
            AND REPLACE(REPLACE(NIP, '-', ''), ' ', '') NOT LIKE '%[^0-9]%'
        THEN 'Poprawny format'
        ELSE 'Niepoprawny format'
    END AS StatusNIP,
    STUFF(STUFF(STUFF(REPLACE(REPLACE(NIP, '-', ''), ' ', ''), 4, 0, '-'), 7, 0, '-'), 10, 0, '-') AS NIPSformatowany
FROM Dostawcy;

-- 2. Ekstrakcja tagów
WITH Tags AS (
    SELECT 
        ProduktID,
        NazwaProduktu,
        Opis,
        value AS Tag
    FROM Produkty
    CROSS APPLY STRING_SPLIT(Opis, ' ')
    WHERE value LIKE '#%'
)
SELECT 
    ProduktID,
    NazwaProduktu,
    STRING_AGG(Tag, ', ') AS Tagi
FROM Tags
GROUP BY ProduktID, NazwaProduktu;

-- 3. Częstość słów w opisach (TOP 10)
WITH Words AS (
    SELECT value AS Slowo
    FROM Produkty
    CROSS APPLY STRING_SPLIT(LOWER(Opis), ' ')
    WHERE LEN(value) > 3
)
SELECT TOP 10
    Slowo,
    COUNT(*) AS Czestosc
FROM Words
GROUP BY Slowo
ORDER BY COUNT(*) DESC;

-- 4. Fuzzy matching - podobne nazwy
SELECT 
    p1.NazwaProduktu AS Produkt1,
    p2.NazwaProduktu AS Produkt2,
    dbo.fn_LevenshteinDistance(p1.NazwaProduktu, p2.NazwaProduktu) AS Podobienstwo
FROM Produkty p1
CROSS JOIN Produkty p2
WHERE p1.ProduktID < p2.ProduktID
    AND LEN(p1.NazwaProduktu) > 10
    AND LEN(p2.NazwaProduktu) > 10
    AND LEFT(p1.NazwaProduktu, 3) = LEFT(p2.NazwaProduktu, 3);

-- 5. Parsowanie logów (przykład)
WITH LogData AS (
    SELECT 
        LogEntry,
        SUBSTRING(LogEntry, 1, 19) AS DataCzas,
        SUBSTRING(LogEntry, 21, CHARINDEX(' ', LogEntry, 21) - 21) AS Poziom,
        SUBSTRING(LogEntry, CHARINDEX(' ', LogEntry, 21) + 1, LEN(LogEntry)) AS Komunikat
    FROM SystemLogs
)
SELECT * FROM LogData
WHERE Poziom = 'ERROR'
ORDER BY DataCzas DESC;
```

## Rozdział 6: Funkcje logiczne - rozwiązania w następnym pliku

*Rozwiązania do rozdziału 6 i projektu końcowego znajdziesz w pliku `rozwiazania-cwiczen-czesc3.md`*
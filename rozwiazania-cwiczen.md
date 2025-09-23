# Rozwiązania ćwiczeń T-SQL

## Rozdział 1: Warunki ograniczające

### Rozwiązania 1.1 - LIKE

```sql
-- 1. Klienci z nazwiskiem kończącym się na "ski" lub "ska"
SELECT * FROM Klienci 
WHERE Nazwisko LIKE '%ski' OR Nazwisko LIKE '%ska';

-- 2. Produkty z nazwą o długości dokładnie 10 znaków
SELECT * FROM Produkty 
WHERE LEN(NazwaProduktu) = 10;
-- Alternatywnie:
SELECT * FROM Produkty 
WHERE NazwaProduktu LIKE '__________';

-- 3. Pracownicy z imieniem A-M
SELECT * FROM Pracownicy 
WHERE Imie LIKE '[A-M]%';

-- 4. Adresy email z domeną gmail.com
SELECT * FROM Klienci 
WHERE Email LIKE '%@gmail.com';

-- 5. Produkty z kodem 3 litery + 3 cyfry
SELECT * FROM Produkty 
WHERE KodProduktu LIKE '[A-Z][A-Z][A-Z][0-9][0-9][0-9]';
```

### Rozwiązania 1.2 - BETWEEN

```sql
-- 1. Zamówienia z Q4 2023
SELECT * FROM Zamowienia 
WHERE DataZamowienia BETWEEN '2023-10-01' AND '2023-12-31';

-- 2. Produkty 50-150 zł, sortowane malejąco
SELECT * FROM Produkty 
WHERE Cena BETWEEN 50 AND 150 
ORDER BY Cena DESC;

-- 3. Pracownicy zatrudnieni 2020-2022
SELECT * FROM Pracownicy 
WHERE DataZatrudnienia BETWEEN '2020-01-01' AND '2022-12-31';

-- 4. Zamówienia o wartości 1000-5000 zł
SELECT z.*, SUM(sz.Cena * sz.Ilosc) AS WartoscZamowienia
FROM Zamowienia z
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY z.ZamowienieID, z.KlientID, z.DataZamowienia, z.Status
HAVING SUM(sz.Cena * sz.Ilosc) BETWEEN 1000 AND 5000;

-- 5. Klienci zarejestrowani w weekendy
SELECT * FROM Klienci 
WHERE DATEPART(WEEKDAY, DataRejestracji) IN (1, 7);
-- Uwaga: W SQL Server domyślnie 1=niedziela, 7=sobota
```

### Rozwiązania 1.3 - IS NULL

```sql
-- 1. Produkty bez opisu
SELECT * FROM Produkty 
WHERE Opis IS NULL;

-- 2. Klienci bez telefonu, ale z emailem
SELECT * FROM Klienci 
WHERE Telefon IS NULL AND Email IS NOT NULL;

-- 3. Niezrealizowane zamówienia
SELECT * FROM Zamowienia 
WHERE DataRealizacji IS NULL;

-- 4. Pracownicy bez przełożonego
SELECT * FROM Pracownicy 
WHERE ManagerID IS NULL;

-- 5. Liczba produktów z/bez wagi
SELECT 
    COUNT(CASE WHEN Waga IS NOT NULL THEN 1 END) AS ProduktyZWaga,
    COUNT(CASE WHEN Waga IS NULL THEN 1 END) AS ProduktyBezWagi,
    COUNT(*) AS WszystkieProdukty
FROM Produkty;
```

### Rozwiązania 1.4 - IN

```sql
-- 1. Zamówienia z wybranych miast
SELECT * FROM Zamowienia 
WHERE Miasto IN ('Warszawa', 'Kraków', 'Wrocław', 'Poznań');

-- 2. Dostępne produkty z kategorii 1,3,5
SELECT * FROM Produkty 
WHERE KategoriaID IN (1, 3, 5) AND StanMagazynowy > 0;

-- 3. Pracownicy z departamentów ze średnią > 5000
SELECT * FROM Pracownicy 
WHERE DepartamentID IN (
    SELECT DepartamentID 
    FROM Pracownicy 
    GROUP BY DepartamentID 
    HAVING AVG(Wynagrodzenie) > 5000
);

-- 4. Klienci z zamówieniami w styczniu 2024
SELECT DISTINCT k.* FROM Klienci k
WHERE k.KlientID IN (
    SELECT KlientID FROM Zamowienia 
    WHERE MONTH(DataZamowienia) = 1 AND YEAR(DataZamowienia) = 2024
);

-- 5. Produkty nigdy nie zamawiane
SELECT * FROM Produkty p
WHERE p.ProduktID NOT IN (
    SELECT DISTINCT ProduktID FROM SzczegolyZamowienia
);
```

### Rozwiązania 1.5 - Łączone warunki

```sql
-- 1. Elektronika "Pro" 1000-3000 zł
SELECT p.* FROM Produkty p
INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
WHERE k.NazwaKategorii = 'Elektronika' 
    AND p.NazwaProduktu LIKE '%Pro%' 
    AND p.Cena BETWEEN 1000 AND 3000;

-- 2. Warszawskie zamówienia 2024 niedostarczone
SELECT z.* FROM Zamowienia z
INNER JOIN Klienci k ON z.KlientID = k.KlientID
WHERE k.Miasto = 'Warszawa' 
    AND YEAR(z.DataZamowienia) = 2024 
    AND z.Status != 'Dostarczone';

-- 3. IT/Sales powyżej średniej departamentu
SELECT p.* FROM Pracownicy p
WHERE p.Departament IN ('IT', 'Sales')
    AND p.Wynagrodzenie > (
        SELECT AVG(Wynagrodzenie) 
        FROM Pracownicy p2 
        WHERE p2.DepartamentID = p.DepartamentID
    );

-- 4. Laptopy/notebooki dostępne <5000 zł
SELECT * FROM Produkty
WHERE (NazwaProduktu LIKE '%laptop%' OR NazwaProduktu LIKE '%notebook%')
    AND StanMagazynowy > 10
    AND Cena < 5000;

-- 5. Klienci 3+ zamówienia w 6 miesięcy
SELECT k.*, COUNT(z.ZamowienieID) AS LiczbaZamowien
FROM Klienci k
INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
WHERE z.DataZamowienia >= DATEADD(MONTH, -6, GETDATE())
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto
HAVING COUNT(z.ZamowienieID) >= 3;
```

## Rozdział 2: ORDER BY i TOP

### Rozwiązania 2.1 - ORDER BY

```sql
-- 1. Pracownicy alfabetycznie
SELECT * FROM Pracownicy 
ORDER BY Nazwisko, Imie;

-- 2. Produkty po cenie i nazwie
SELECT * FROM Produkty 
ORDER BY Cena ASC, NazwaProduktu ASC;

-- 3. Zamówienia z ostatnich 30 dni
SELECT * FROM Zamowienia 
WHERE DataZamowienia >= DATEADD(DAY, -30, GETDATE())
ORDER BY DataZamowienia DESC;

-- 4. Kategorie po liczbie produktów
SELECT k.*, COUNT(p.ProduktID) AS LiczbaProduktow
FROM Kategorie k
LEFT JOIN Produkty p ON k.KategoriaID = p.KategoriaID
GROUP BY k.KategoriaID, k.NazwaKategorii
ORDER BY COUNT(p.ProduktID) DESC;

-- 5. Klienci po wartości zamówień
SELECT k.*, SUM(sz.Cena * sz.Ilosc) AS LacznaWartosc
FROM Klienci k
INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto
ORDER BY SUM(sz.Cena * sz.Ilosc) DESC;
```

### Rozwiązania 2.2 - TOP

```sql
-- 1. 5 najdroższych z każdej kategorii
WITH RankedProducts AS (
    SELECT *, 
        ROW_NUMBER() OVER (PARTITION BY KategoriaID ORDER BY Cena DESC) AS RowNum
    FROM Produkty
)
SELECT * FROM RankedProducts WHERE RowNum <= 5;

-- 2. 10 ostatnio zatrudnionych
SELECT TOP 10 * FROM Pracownicy 
ORDER BY DataZatrudnienia DESC;

-- 3. Top 20% klientów po liczbie zamówień
SELECT TOP 20 PERCENT k.*, COUNT(z.ZamowienieID) AS LiczbaZamowien
FROM Klienci k
INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto
ORDER BY COUNT(z.ZamowienieID) DESC;

-- 4. 3 najlepiej sprzedające się w miesiącu
SELECT TOP 3 p.*, SUM(sz.Ilosc) AS SprzedaneIlosci
FROM Produkty p
INNER JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE z.DataZamowienia >= DATEADD(MONTH, -1, GETDATE())
GROUP BY p.ProduktID, p.NazwaProduktu, p.Cena, p.KategoriaID, p.StanMagazynowy
ORDER BY SUM(sz.Ilosc) DESC;

-- 5. Top 5 miast z WITH TIES
SELECT TOP 5 WITH TIES Miasto, COUNT(*) AS LiczbaZamowien
FROM Zamowienia
GROUP BY Miasto
ORDER BY COUNT(*) DESC;
```

### Rozwiązania 2.3 - Zaawansowane sortowanie

```sql
-- 1. Promocyjne najpierw, potem popularność
SELECT p.*, COALESCE(s.Sprzedane, 0) AS Popularnosc
FROM Produkty p
LEFT JOIN (
    SELECT ProduktID, SUM(Ilosc) AS Sprzedane
    FROM SzczegolyZamowienia
    GROUP BY ProduktID
) s ON p.ProduktID = s.ProduktID
ORDER BY 
    CASE WHEN p.Promocja = 1 THEN 0 ELSE 1 END,
    COALESCE(s.Sprzedane, 0) DESC;

-- 2. Kierownicy najpierw, potem po stażu
SELECT * FROM Pracownicy
ORDER BY 
    CASE WHEN ManagerID IS NULL THEN 0 ELSE 1 END,
    DATEDIFF(DAY, DataZatrudnienia, GETDATE()) DESC;

-- 3. Własna kolejność statusów
SELECT * FROM Zamowienia
ORDER BY 
    CASE Status
        WHEN 'Nowe' THEN 1
        WHEN 'W realizacji' THEN 2
        WHEN 'Wysłane' THEN 3
        WHEN 'Dostarczone' THEN 4
        WHEN 'Anulowane' THEN 5
        ELSE 6
    END;

-- 4. NULL na końcu
SELECT * FROM Produkty
ORDER BY 
    CASE WHEN Opis IS NULL THEN 1 ELSE 0 END,
    NazwaProduktu;

-- 5. Dynamiczne TOP N
DECLARE @sql NVARCHAR(MAX);
SET @sql = '
WITH CategoryTops AS (
    SELECT p.*, k.NazwaKategorii,
        ROW_NUMBER() OVER (PARTITION BY p.KategoriaID ORDER BY p.Cena DESC) AS RowNum,
        CASE k.NazwaKategorii
            WHEN ''Elektronika'' THEN 10
            WHEN ''Książki'' THEN 5
            ELSE 3
        END AS TopN
    FROM Produkty p
    INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
)
SELECT * FROM CategoryTops WHERE RowNum <= TopN';
EXEC sp_executesql @sql;
```

## Rozdział 3: CASE i DISTINCT

### Rozwiązania 3.1 - CASE

```sql
-- 1. Klasyfikacja cenowa
SELECT 
    NazwaProduktu,
    Cena,
    CASE 
        WHEN Cena < 100 THEN 'Tani'
        WHEN Cena BETWEEN 100 AND 500 THEN 'Średni'
        ELSE 'Drogi'
    END AS KlasyfikacjaCenowa
FROM Produkty;

-- 2. Status magazynowy
SELECT 
    NazwaProduktu,
    StanMagazynowy,
    CASE 
        WHEN StanMagazynowy = 0 THEN 'Brak'
        WHEN StanMagazynowy BETWEEN 1 AND 5 THEN 'Krytyczny'
        WHEN StanMagazynowy BETWEEN 6 AND 20 THEN 'Niski'
        ELSE 'Optymalny'
    END AS StatusMagazynowy
FROM Produkty;

-- 3. Ocena klienta
SELECT 
    k.*,
    COUNT(z.ZamowienieID) AS LiczbaZamowien,
    CASE 
        WHEN COUNT(z.ZamowienieID) BETWEEN 0 AND 2 THEN 'Nowy'
        WHEN COUNT(z.ZamowienieID) BETWEEN 3 AND 10 THEN 'Stały'
        ELSE 'VIP'
    END AS TypKlienta
FROM Klienci k
LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto;

-- 4. Bonus pracowniczy
SELECT 
    *,
    DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) AS LataPracy,
    Wynagrodzenie * CASE 
        WHEN DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) < 2 THEN 0.05
        WHEN DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) BETWEEN 2 AND 5 THEN 0.10
        ELSE 0.15
    END AS Bonus
FROM Pracownicy;

-- 5. Priorytet dostawy
SELECT 
    z.*,
    SUM(sz.Cena * sz.Ilosc) AS WartoscZamowienia,
    CASE 
        WHEN SUM(sz.Cena * sz.Ilosc) > 5000 AND z.Miasto = 'Warszawa' THEN 'Ekspres'
        WHEN SUM(sz.Cena * sz.Ilosc) > 5000 OR z.Miasto IN ('Warszawa', 'Kraków') THEN 'Priorytet'
        ELSE 'Standard'
    END AS PriorytetDostawy
FROM Zamowienia z
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY z.ZamowienieID, z.KlientID, z.DataZamowienia, z.Status, z.Miasto;
```

### Rozwiązania 3.2 - DISTINCT

```sql
-- 1. Unikalne miasta zamówień
SELECT DISTINCT Miasto 
FROM Zamowienia 
WHERE Miasto IS NOT NULL
ORDER BY Miasto;

-- 2. Unikalne kategoria-dostawca
SELECT DISTINCT k.NazwaKategorii, d.NazwaDostawcy
FROM Produkty p
INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
INNER JOIN Dostawcy d ON p.DostawcaID = d.DostawcaID
ORDER BY k.NazwaKategorii, d.NazwaDostawcy;

-- 3. Unikalni klienci miesięcznie 2024
SELECT 
    MONTH(DataZamowienia) AS Miesiac,
    COUNT(DISTINCT KlientID) AS UnikalniKlienci
FROM Zamowienia
WHERE YEAR(DataZamowienia) = 2024
GROUP BY MONTH(DataZamowienia)
ORDER BY Miesiac;

-- 4. Unikalne pary pracownik-manager
SELECT DISTINCT 
    p1.Imie + ' ' + p1.Nazwisko AS Pracownik,
    p2.Imie + ' ' + p2.Nazwisko AS Manager
FROM Pracownicy p1
INNER JOIN Pracownicy p2 ON p1.ManagerID = p2.PracownikID
ORDER BY Manager, Pracownik;

-- 5. Porównanie COUNT
SELECT 
    'Wszystkie wiersze' AS Typ, COUNT(*) AS Liczba FROM Zamowienia
UNION ALL
SELECT 
    'Unikalne miasta', COUNT(DISTINCT Miasto) FROM Zamowienia
UNION ALL
SELECT 
    'Unikalni klienci', COUNT(DISTINCT KlientID) FROM Zamowienia
UNION ALL
SELECT 
    'Unikalne daty', COUNT(DISTINCT CAST(DataZamowienia AS DATE)) FROM Zamowienia;
```

---

*Rozwiązania do pozostałych rozdziałów znajdziesz w pliku `rozwiazania-cwiczen-czesc2.md`*
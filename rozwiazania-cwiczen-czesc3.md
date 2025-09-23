# Rozwiązania ćwiczeń T-SQL - Część 3

## Rozdział 6: Funkcje logiczne

### Rozwiązania 6.1 - Podstawowe operatory logiczne

```sql
-- 1. Produkty do natychmiastowej wysyłki
SELECT * FROM Produkty
WHERE StanMagazynowy > 0 AND Aktywny = 1;

-- 2. Zamówienia wymagające uwagi
SELECT * FROM Zamowienia
WHERE (DATEDIFF(DAY, DataZamowienia, GETDATE()) > 7 AND Status != 'Dostarczone')
   OR Reklamacja = 1
   OR (SELECT SUM(Cena * Ilosc) FROM SzczegolyZamowienia WHERE ZamowienieID = Zamowienia.ZamowienieID) > 10000;

-- 3. Pracownicy do awansu
SELECT * FROM Pracownicy
WHERE DATEDIFF(YEAR, DataZatrudnienia, GETDATE()) > 3
  AND OcenaRoczna > 4
  AND ManagerID IS NOT NULL;

-- 4. Klienci do programu lojalnościowego
SELECT k.*, 
       COUNT(z.ZamowienieID) AS LiczbaZamowien,
       COALESCE(SUM(sz.Cena * sz.Ilosc), 0) AS WartoscZamowien
FROM Klienci k
LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
LEFT JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto
HAVING COUNT(z.ZamowienieID) > 5 OR COALESCE(SUM(sz.Cena * sz.Ilosc), 0) > 5000;

-- 5. Produkty do przeceny
SELECT p.*,
       DATEDIFF(DAY, p.DataDodania, GETDATE()) AS DniNaMagazynie
FROM Produkty p
WHERE p.StanMagazynowy > 100 
   OR DATEDIFF(DAY, p.DataDodania, GETDATE()) > 180;
```

### Rozwiązania 6.2 - Funkcje warunkowe

```sql
-- 1. Obliczanie rabatu
SELECT 
    k.*,
    COUNT(z.ZamowienieID) AS LiczbaZamowien,
    IIF(COUNT(z.ZamowienieID) > 10, 'VIP',
        IIF(COUNT(z.ZamowienieID) > 5, 'Stały', 'Zwykły')) AS TypKlienta,
    IIF(COUNT(z.ZamowienieID) > 10, 0.10,
        IIF(COUNT(z.ZamowienieID) > 5, 0.05, 0.00)) AS Rabat
FROM Klienci k
LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto;

-- 2. Preferowany kontakt
SELECT 
    Imie,
    Nazwisko,
    COALESCE(Telefon, Email, 'Brak kontaktu') AS PreferowanyKontakt
FROM Klienci;

-- 3. Bezpieczne dzielenie
SELECT 
    NazwaProduktu,
    StanMagazynowy,
    SprzedanychSztuk,
    CASE 
        WHEN NULLIF(SprzedanychSztuk, 0) IS NOT NULL 
        THEN StanMagazynowy / CAST(SprzedanychSztuk AS FLOAT)
        ELSE NULL 
    END AS WskaznikRotacji
FROM Produkty;

-- 4. Status dostępności z fallback
SELECT 
    p.NazwaProduktu,
    COALESCE(
        CASE WHEN p.StanMagazynowy > 0 THEN 'Dostępny' END,
        CASE WHEN d.StanUDostawcy > 0 THEN 'Dostępny u dostawcy' END,
        'Niedostępny'
    ) AS StatusDostepnosci
FROM Produkty p
LEFT JOIN DostawcyProdukty d ON p.ProduktID = d.ProduktID;

-- 5. Dynamiczne przypisanie regionu
SELECT 
    *,
    CASE 
        WHEN KodPocztowy LIKE '0[0-9]-%' THEN 'Mazowieckie'
        WHEN KodPocztowy LIKE '1[0-9]-%' THEN 'Mazowieckie'
        WHEN KodPocztowy LIKE '3[0-3]-%' THEN 'Małopolskie'
        WHEN KodPocztowy LIKE '5[0-9]-%' THEN 'Dolnośląskie'
        WHEN KodPocztowy LIKE '6[0-9]-%' THEN 'Wielkopolskie'
        WHEN KodPocztowy LIKE '8[0-9]-%' THEN 'Pomorskie'
        ELSE 'Inne'
    END AS Region
FROM Adresy;
```

### Rozwiązania 6.3 - EXISTS i podzapytania

```sql
-- 1. Klienci, którzy zamówili każdy produkt z kategorii "Bestsellery"
SELECT k.* FROM Klienci k
WHERE NOT EXISTS (
    SELECT p.ProduktID 
    FROM Produkty p
    INNER JOIN Kategorie kat ON p.KategoriaID = kat.KategoriaID
    WHERE kat.NazwaKategorii = 'Bestsellery'
    AND NOT EXISTS (
        SELECT 1 
        FROM Zamowienia z
        INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
        WHERE z.KlientID = k.KlientID AND sz.ProduktID = p.ProduktID
    )
);

-- 2. Produkty droższe od wszystkich w swojej kategorii z poprzedniego roku
SELECT p1.* FROM Produkty p1
WHERE p1.Cena > ALL (
    SELECT p2.Cena 
    FROM Produkty p2
    WHERE p2.KategoriaID = p1.KategoriaID
    AND YEAR(p2.DataDodania) = YEAR(GETDATE()) - 1
);

-- 3. Pracownicy obsługujący zamówienia we wszystkich miastach
SELECT p.* FROM Pracownicy p
WHERE NOT EXISTS (
    SELECT DISTINCT z.Miasto 
    FROM Zamowienia z
    WHERE NOT EXISTS (
        SELECT 1 
        FROM Zamowienia z2
        WHERE z2.PracownikID = p.PracownikID 
        AND z2.Miasto = z.Miasto
    )
);

-- 4. Kategorie bez zwrotów
SELECT k.* FROM Kategorie k
WHERE NOT EXISTS (
    SELECT 1
    FROM Produkty p
    INNER JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    INNER JOIN Zwroty zw ON sz.SzczegolyID = zw.SzczegolyID
    WHERE p.KategoriaID = k.KategoriaID
);

-- 5. Dostawcy z wszystkimi produktami ocenionymi > 4
SELECT d.* FROM Dostawcy d
WHERE NOT EXISTS (
    SELECT 1
    FROM Produkty p
    WHERE p.DostawcaID = d.DostawcaID
    AND (p.SredniaOcena <= 4 OR p.SredniaOcena IS NULL)
);
```

### Rozwiązania 6.4 - Złożona logika biznesowa

```sql
-- 1. System punktacji klientów
WITH CustomerMetrics AS (
    SELECT 
        k.KlientID,
        k.Imie + ' ' + k.Nazwisko AS Klient,
        COUNT(DISTINCT z.ZamowienieID) AS LiczbaZamowien,
        COALESCE(SUM(sz.Cena * sz.Ilosc), 0) AS WartoscZamowien,
        DATEDIFF(DAY, MAX(z.DataZamowienia), GETDATE()) AS DniOdOstatniegoZamowienia,
        COUNT(DISTINCT zw.ZwrotID) AS LiczbaZwrotow,
        COUNT(DISTINCT pol.PoleconyKlientID) AS LiczbaPolecen
    FROM Klienci k
    LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
    LEFT JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    LEFT JOIN Zwroty zw ON sz.SzczegolyID = zw.SzczegolyID
    LEFT JOIN Polecenia pol ON k.KlientID = pol.PolecajacyKlientID
    GROUP BY k.KlientID, k.Imie, k.Nazwisko
)
SELECT 
    *,
    -- Punkty za częstotliwość (max 25)
    CASE 
        WHEN DniOdOstatniegoZamowienia <= 30 THEN 25
        WHEN DniOdOstatniegoZamowienia <= 60 THEN 20
        WHEN DniOdOstatniegoZamowienia <= 90 THEN 15
        WHEN DniOdOstatniegoZamowienia <= 180 THEN 10
        ELSE 5
    END +
    -- Punkty za wartość (max 40)
    CASE 
        WHEN WartoscZamowien > 10000 THEN 40
        WHEN WartoscZamowien > 5000 THEN 30
        WHEN WartoscZamowien > 2000 THEN 20
        WHEN WartoscZamowien > 500 THEN 10
        ELSE 5
    END +
    -- Punkty za brak zwrotów (max 20)
    CASE 
        WHEN LiczbaZwrotow = 0 AND LiczbaZamowien > 0 THEN 20
        WHEN LiczbaZwrotow * 1.0 / NULLIF(LiczbaZamowien, 0) < 0.05 THEN 15
        WHEN LiczbaZwrotow * 1.0 / NULLIF(LiczbaZamowien, 0) < 0.1 THEN 10
        ELSE 0
    END +
    -- Punkty za polecenia (max 15)
    CASE 
        WHEN LiczbaPolecen >= 5 THEN 15
        WHEN LiczbaPolecen >= 3 THEN 10
        WHEN LiczbaPolecen >= 1 THEN 5
        ELSE 0
    END AS PunktyLojalnosci
FROM CustomerMetrics
ORDER BY PunktyLojalnosci DESC;

-- 2. Automatyczne priorytety zamówień
SELECT 
    z.*,
    CASE 
        -- Priorytet 1 - Krytyczny
        WHEN k.TypKlienta = 'VIP' AND sz_sum.Wartosc > 5000 THEN 1
        WHEN z.Ekspres = 1 AND sz_sum.Wartosc > 2000 THEN 1
        WHEN DATEPART(WEEKDAY, z.DataZamowienia) = 6 AND z.Ekspres = 1 THEN 1
        
        -- Priorytet 2 - Wysoki
        WHEN k.TypKlienta = 'VIP' THEN 2
        WHEN sz_sum.Wartosc > 3000 THEN 2
        WHEN z.Ekspres = 1 THEN 2
        
        -- Priorytet 3 - Normalny
        WHEN sz_sum.Wartosc > 1000 THEN 3
        WHEN k.TypKlienta = 'Stały' THEN 3
        
        -- Priorytet 4 - Niski
        ELSE 4
    END AS Priorytet,
    
    CASE 
        WHEN k.TypKlienta = 'VIP' AND sz_sum.Wartosc > 5000 THEN 'VIP + Wysoka wartość'
        WHEN z.Ekspres = 1 AND sz_sum.Wartosc > 2000 THEN 'Ekspres + Wysoka wartość'
        WHEN DATEPART(WEEKDAY, z.DataZamowienia) = 6 AND z.Ekspres = 1 THEN 'Piątek + Ekspres'
        WHEN k.TypKlienta = 'VIP' THEN 'Klient VIP'
        WHEN sz_sum.Wartosc > 3000 THEN 'Wysoka wartość zamówienia'
        WHEN z.Ekspres = 1 THEN 'Dostawa ekspresowa'
        WHEN sz_sum.Wartosc > 1000 THEN 'Średnia wartość zamówienia'
        WHEN k.TypKlienta = 'Stały' THEN 'Stały klient'
        ELSE 'Standardowe'
    END AS PowodPriorytetu
FROM Zamowienia z
INNER JOIN Klienci k ON z.KlientID = k.KlientID
INNER JOIN (
    SELECT ZamowienieID, SUM(Cena * Ilosc) AS Wartosc
    FROM SzczegolyZamowienia
    GROUP BY ZamowienieID
) sz_sum ON z.ZamowienieID = sz_sum.ZamowienieID;

-- 3. Wykrywanie podejrzanych transakcji
WITH TransactionPatterns AS (
    SELECT 
        z.ZamowienieID,
        z.KlientID,
        z.DataZamowienia,
        k.DataRejestracji,
        sz_sum.Wartosc,
        sz_sum.LiczbaProduktow,
        k.LiczbaZamowien,
        AVG(sz_sum.Wartosc) OVER (PARTITION BY z.KlientID) AS SredniaWartoscKlienta,
        COUNT(*) OVER (PARTITION BY z.KlientID, CAST(z.DataZamowienia AS DATE)) AS ZamowieniaWDniu
    FROM Zamowienia z
    INNER JOIN (
        SELECT 
            ZamowienieID, 
            SUM(Cena * Ilosc) AS Wartosc,
            COUNT(DISTINCT ProduktID) AS LiczbaProduktow
        FROM SzczegolyZamowienia
        GROUP BY ZamowienieID
    ) sz_sum ON z.ZamowienieID = sz_sum.ZamowienieID
    INNER JOIN (
        SELECT 
            k.KlientID, 
            k.DataRejestracji,
            COUNT(z.ZamowienieID) AS LiczbaZamowien
        FROM Klienci k
        LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
        GROUP BY k.KlientID, k.DataRejestracji
    ) k ON z.KlientID = k.KlientID
)
SELECT 
    *,
    CASE 
        WHEN Wartosc > SredniaWartoscKlienta * 5 AND LiczbaZamowien < 3 THEN 'Podejrzane - nowy klient, wysoka wartość'
        WHEN DATEDIFF(DAY, DataRejestracji, DataZamowienia) < 1 AND Wartosc > 1000 THEN 'Podejrzane - zamówienie w dniu rejestracji'
        WHEN ZamowieniaWDniu > 3 THEN 'Podejrzane - wiele zamówień w jednym dniu'
        WHEN LiczbaProduktow > 20 THEN 'Podejrzane - bardzo dużo różnych produktów'
        WHEN DATEPART(HOUR, DataZamowienia) BETWEEN 2 AND 5 THEN 'Podejrzane - zamówienie w nocy'
        ELSE 'OK'
    END AS StatusBezpieczenstwa
FROM TransactionPatterns
WHERE Wartosc > SredniaWartoscKlienta * 5 
   OR (DATEDIFF(DAY, DataRejestracji, DataZamowienia) < 1 AND Wartosc > 1000)
   OR ZamowieniaWDniu > 3
   OR LiczbaProduktow > 20
   OR DATEPART(HOUR, DataZamowienia) BETWEEN 2 AND 5;

-- 4. Optymalizacja stanów magazynowych
WITH ProductAnalysis AS (
    SELECT 
        p.ProduktID,
        p.NazwaProduktu,
        p.StanMagazynowy,
        p.MinimalnyStanMagazynowy,
        AVG(CAST(sz.Ilosc AS FLOAT)) AS SredniaSprzedazDzienna,
        STDEV(CAST(sz.Ilosc AS FLOAT)) AS OdchylenieSprzedazy,
        -- Sezonowość
        AVG(CASE WHEN MONTH(z.DataZamowienia) IN (11, 12) THEN sz.Ilosc ELSE NULL END) AS SprzedazGrudzen,
        AVG(CASE WHEN MONTH(z.DataZamowienia) IN (6, 7, 8) THEN sz.Ilosc ELSE NULL END) AS SprzedazLato,
        -- Trend
        AVG(CASE WHEN z.DataZamowienia > DATEADD(MONTH, -3, GETDATE()) THEN sz.Ilosc END) AS Sprzedaz3Miesiace,
        AVG(CASE WHEN z.DataZamowienia > DATEADD(MONTH, -12, GETDATE()) THEN sz.Ilosc END) AS Sprzedaz12Miesiecy
    FROM Produkty p
    LEFT JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia > DATEADD(YEAR, -1, GETDATE())
    GROUP BY p.ProduktID, p.NazwaProduktu, p.StanMagazynowy, p.MinimalnyStanMagazynowy
)
SELECT 
    *,
    -- Optymalny stan magazynowy
    CEILING(
        CASE 
            -- Produkt sezonowy - grudzień
            WHEN MONTH(GETDATE()) IN (10, 11) AND SprzedazGrudzen > SredniaSprzedazDzienna * 2 
            THEN SprzedazGrudzen * 30 + (OdchylenieSprzedazy * 2)
            
            -- Produkt sezonowy - lato
            WHEN MONTH(GETDATE()) IN (5, 6) AND SprzedazLato > SredniaSprzedazDzienna * 1.5
            THEN SprzedazLato * 30 + (OdchylenieSprzedazy * 2)
            
            -- Trend rosnący
            WHEN Sprzedaz3Miesiace > Sprzedaz12Miesiecy * 1.2
            THEN Sprzedaz3Miesiace * 30 + (OdchylenieSprzedazy * 2)
            
            -- Standardowy
            ELSE SredniaSprzedazDzienna * 30 + (OdchylenieSprzedazy * 2)
        END
    ) AS OptymalnyStanMagazynowy,
    
    -- Rekomendacja
    CASE 
        WHEN StanMagazynowy < MinimalnyStanMagazynowy THEN 'PILNE - Zamów natychmiast'
        WHEN StanMagazynowy < SredniaSprzedazDzienna * 7 THEN 'Zamów w tym tygodniu'
        WHEN StanMagazynowy > SredniaSprzedazDzienna * 90 THEN 'Nadmiar - rozważ promocję'
        ELSE 'Stan optymalny'
    END AS Rekomendacja
FROM ProductAnalysis
WHERE SredniaSprzedazDzienna > 0;

-- 5. Rekomendacje produktów
WITH CustomerPreferences AS (
    SELECT 
        z.KlientID,
        p.KategoriaID,
        COUNT(DISTINCT sz.ProduktID) AS RozneProdukt,
        SUM(sz.Ilosc) AS LacznaIlosc,
        AVG(p.Cena) AS SredniaCena
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    INNER JOIN Produkty p ON sz.ProduktID = p.ProduktID
    WHERE z.DataZamowienia > DATEADD(MONTH, -6, GETDATE())
    GROUP BY z.KlientID, p.KategoriaID
),
ProductSimilarity AS (
    SELECT 
        p1.ProduktID AS ProduktID1,
        p2.ProduktID AS ProduktID2,
        COUNT(DISTINCT sz1.ZamowienieID) AS WspolneZamowienia
    FROM SzczegolyZamowienia sz1
    INNER JOIN SzczegolyZamowienia sz2 ON sz1.ZamowienieID = sz2.ZamowienieID AND sz1.ProduktID < sz2.ProduktID
    INNER JOIN Produkty p1 ON sz1.ProduktID = p1.ProduktID
    INNER JOIN Produkty p2 ON sz2.ProduktID = p2.ProduktID
    GROUP BY p1.ProduktID, p2.ProduktID
)
SELECT 
    k.KlientID,
    k.Imie + ' ' + k.Nazwisko AS Klient,
    p.NazwaProduktu AS RekomendowanyProdukt,
    'Kategoria preferowana' AS PowodRekomendacji,
    cp.LacznaIlosc AS PopularoscKategorii
FROM Klienci k
INNER JOIN CustomerPreferences cp ON k.KlientID = cp.KlientID
INNER JOIN Produkty p ON cp.KategoriaID = p.KategoriaID
WHERE NOT EXISTS (
    SELECT 1 
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    WHERE z.KlientID = k.KlientID AND sz.ProduktID = p.ProduktID
)
AND p.Cena BETWEEN cp.SredniaCena * 0.8 AND cp.SredniaCena * 1.2
AND p.StanMagazynowy > 0

UNION ALL

SELECT 
    k.KlientID,
    k.Imie + ' ' + k.Nazwisko,
    p2.NazwaProduktu,
    'Często kupowane razem',
    ps.WspolneZamowienia
FROM Klienci k
INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
INNER JOIN ProductSimilarity ps ON sz.ProduktID = ps.ProduktID1
INNER JOIN Produkty p2 ON ps.ProduktID2 = p2.ProduktID
WHERE NOT EXISTS (
    SELECT 1 
    FROM Zamowienia z2
    INNER JOIN SzczegolyZamowienia sz2 ON z2.ZamowienieID = sz2.ZamowienieID
    WHERE z2.KlientID = k.KlientID AND sz2.ProduktID = p2.ProduktID
)
AND ps.WspolneZamowienia > 10
ORDER BY KlientID, PopularoscKategorii DESC;
```

## Rozdział 7: Projekt końcowy

### Dashboard sprzedażowy

```sql
-- 1. Sprzedaż z porównaniem do poprzedniego okresu
WITH SalesData AS (
    SELECT 
        CAST(z.DataZamowienia AS DATE) AS Data,
        SUM(sz.Cena * sz.Ilosc) AS Sprzedaz
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    WHERE z.DataZamowienia >= DATEADD(YEAR, -2, GETDATE())
    GROUP BY CAST(z.DataZamowienia AS DATE)
),
Comparisons AS (
    SELECT 
        Data,
        Sprzedaz,
        -- Dzień poprzedni
        LAG(Sprzedaz, 1) OVER (ORDER BY Data) AS SprzedazDzienPoprzedni,
        -- Tydzień temu
        LAG(Sprzedaz, 7) OVER (ORDER BY Data) AS SprzedazTydzienTemu,
        -- Miesiąc temu
        LAG(Sprzedaz, 30) OVER (ORDER BY Data) AS SprzedazMiesiacTemu,
        -- Rok temu
        LAG(Sprzedaz, 365) OVER (ORDER BY Data) AS SprzedazRokTemu
    FROM SalesData
)
SELECT 
    Data,
    Sprzedaz,
    FORMAT((Sprzedaz - SprzedazDzienPoprzedni) / NULLIF(SprzedazDzienPoprzedni, 0), 'P') AS ZmianaDzien,
    FORMAT((Sprzedaz - SprzedazTydzienTemu) / NULLIF(SprzedazTydzienTemu, 0), 'P') AS ZmianaTydzien,
    FORMAT((Sprzedaz - SprzedazMiesiacTemu) / NULLIF(SprzedazMiesiacTemu, 0), 'P') AS ZmianaMiesiac,
    FORMAT((Sprzedaz - SprzedazRokTemu) / NULLIF(SprzedazRokTemu, 0), 'P') AS ZmianaRok
FROM Comparisons
WHERE Data >= DATEADD(DAY, -30, GETDATE())
ORDER BY Data DESC;

-- 2. TOP 10 produktów i kategorii
-- TOP 10 produktów
SELECT TOP 10
    p.NazwaProduktu,
    SUM(sz.Ilosc) AS SprzedaneIlosci,
    SUM(sz.Cena * sz.Ilosc) AS Przychod,
    FORMAT(AVG(sz.Cena), 'C', 'pl-PL') AS SredniaCena
FROM SzczegolyZamowienia sz
INNER JOIN Produkty p ON sz.ProduktID = p.ProduktID
INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE z.DataZamowienia >= DATEADD(MONTH, -1, GETDATE())
GROUP BY p.ProduktID, p.NazwaProduktu
ORDER BY SUM(sz.Cena * sz.Ilosc) DESC;

-- TOP 10 kategorii
SELECT TOP 10
    k.NazwaKategorii,
    COUNT(DISTINCT p.ProduktID) AS LiczbaProduktow,
    SUM(sz.Ilosc) AS SprzedaneIlosci,
    SUM(sz.Cena * sz.Ilosc) AS Przychod
FROM SzczegolyZamowienia sz
INNER JOIN Produkty p ON sz.ProduktID = p.ProduktID
INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE z.DataZamowienia >= DATEADD(MONTH, -1, GETDATE())
GROUP BY k.KategoriaID, k.NazwaKategorii
ORDER BY SUM(sz.Cena * sz.Ilosc) DESC;

-- 3. Analiza geograficzna
SELECT 
    a.Miasto,
    a.Wojewodztwo,
    COUNT(DISTINCT z.KlientID) AS LiczbaKlientow,
    COUNT(z.ZamowienieID) AS LiczbaZamowien,
    SUM(sz.Cena * sz.Ilosc) AS Przychod,
    AVG(sz.Cena * sz.Ilosc) AS SredniaWartoscZamowienia
FROM Zamowienia z
INNER JOIN Klienci k ON z.KlientID = k.KlientID
INNER JOIN Adresy a ON k.AdresID = a.AdresID
INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
WHERE z.DataZamowienia >= DATEADD(MONTH, -3, GETDATE())
GROUP BY a.Miasto, a.Wojewodztwo
ORDER BY SUM(sz.Cena * sz.Ilosc) DESC;

-- 4. Trendy i sezonowość
WITH MonthlySales AS (
    SELECT 
        YEAR(z.DataZamowienia) AS Rok,
        MONTH(z.DataZamowienia) AS Miesiac,
        SUM(sz.Cena * sz.Ilosc) AS Sprzedaz,
        COUNT(DISTINCT z.KlientID) AS LiczbaKlientow,
        COUNT(z.ZamowienieID) AS LiczbaZamowien
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY YEAR(z.DataZamowienia), MONTH(z.DataZamowienia)
),
TrendAnalysis AS (
    SELECT 
        *,
        AVG(Sprzedaz) OVER (ORDER BY Rok, Miesiac ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MA3,
        AVG(Sprzedaz) OVER (ORDER BY Rok, Miesiac ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS MA12
    FROM MonthlySales
)
SELECT 
    FORMAT(DATEFROMPARTS(Rok, Miesiac, 1), 'yyyy-MM') AS Okres,
    Sprzedaz,
    ROUND(MA3, 2) AS SredniaKroczaca3M,
    ROUND(MA12, 2) AS SredniaKroczaca12M,
    CASE 
        WHEN MA3 > MA12 * 1.05 THEN 'Trend rosnący'
        WHEN MA3 < MA12 * 0.95 THEN 'Trend spadkowy'
        ELSE 'Stabilny'
    END AS Trend,
    LiczbaKlientow,
    LiczbaZamowien
FROM TrendAnalysis
WHERE Rok >= YEAR(GETDATE()) - 2
ORDER BY Rok DESC, Miesiac DESC;
```

### Analiza klientów

```sql
-- 1. Segmentacja RFM
WITH RFMData AS (
    SELECT 
        k.KlientID,
        k.Imie + ' ' + k.Nazwisko AS Klient,
        MAX(z.DataZamowienia) AS OstatnieZamowienie,
        COUNT(z.ZamowienieID) AS LiczbaZamowien,
        SUM(sz.Cena * sz.Ilosc) AS WartoscZamowien,
        DATEDIFF(DAY, MAX(z.DataZamowienia), GETDATE()) AS Recency
    FROM Klienci k
    LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
    LEFT JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY k.KlientID, k.Imie, k.Nazwisko
),
RFMScores AS (
    SELECT 
        *,
        NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
        NTILE(5) OVER (ORDER BY LiczbaZamowien) AS F_Score,
        NTILE(5) OVER (ORDER BY WartoscZamowien) AS M_Score
    FROM RFMData
)
SELECT 
    *,
    CONCAT(R_Score, F_Score, M_Score) AS RFM_Score,
    CASE 
        WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
        WHEN R_Score >= 3 AND F_Score >= 3 AND M_Score >= 4 THEN 'Loyal Customers'
        WHEN R_Score >= 3 AND F_Score <= 2 AND M_Score >= 3 THEN 'Potential Loyalists'
        WHEN R_Score >= 4 AND F_Score <= 2 AND M_Score <= 2 THEN 'New Customers'
        WHEN R_Score = 3 AND F_Score = 3 AND M_Score = 3 THEN 'Need Attention'
        WHEN R_Score <= 2 AND F_Score >= 3 AND M_Score >= 3 THEN 'At Risk'
        WHEN R_Score <= 2 AND F_Score >= 4 AND M_Score >= 4 THEN 'Cant Lose Them'
        WHEN R_Score <= 2 AND F_Score = 2 AND M_Score = 2 THEN 'Hibernating'
        WHEN R_Score <= 2 AND F_Score <= 2 AND M_Score >= 3 THEN 'Lost High Value'
        ELSE 'Lost'
    END AS Segment
FROM RFMScores
ORDER BY RFM_Score DESC;

-- 2. Customer Lifetime Value
WITH CustomerValue AS (
    SELECT 
        k.KlientID,
        k.Imie + ' ' + k.Nazwisko AS Klient,
        MIN(z.DataZamowienia) AS PierwszeZamowienie,
        MAX(z.DataZamowienia) AS OstatnieZamowienie,
        COUNT(DISTINCT z.ZamowienieID) AS LiczbaZamowien,
        SUM(sz.Cena * sz.Ilosc) AS CalkowitaWartosc,
        DATEDIFF(MONTH, MIN(z.DataZamowienia), MAX(z.DataZamowienia)) + 1 AS MiesiaceAktywnosci
    FROM Klienci k
    INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    GROUP BY k.KlientID, k.Imie, k.Nazwisko
),
CLVCalculation AS (
    SELECT 
        *,
        CalkowitaWartosc / NULLIF(MiesiaceAktywnosci, 0) AS SredniaMiesieczna,
        LiczbaZamowien * 1.0 / NULLIF(MiesiaceAktywnosci, 0) AS CzestotliwoscMiesieczna,
        CalkowitaWartosc / LiczbaZamowien AS SredniaWartoscZamowienia
    FROM CustomerValue
)
SELECT 
    *,
    -- Prosty CLV: średnia miesięczna * przewidywany czas życia klienta (24 miesiące)
    SredniaMiesieczna * 24 AS CLV_24M,
    -- Zaawansowany CLV z uwzględnieniem retencji
    SredniaMiesieczna * 24 * 
    CASE 
        WHEN DATEDIFF(DAY, OstatnieZamowienie, GETDATE()) < 90 THEN 0.8  -- Aktywny
        WHEN DATEDIFF(DAY, OstatnieZamowienie, GETDATE()) < 180 THEN 0.5 -- Zagrożony
        ELSE 0.2 -- Nieaktywny
    END AS CLV_Adjusted
FROM CLVCalculation
ORDER BY CLV_24M DESC;

-- 3. Analiza koszyka
WITH BasketAnalysis AS (
    SELECT 
        z.ZamowienieID,
        z.KlientID,
        COUNT(DISTINCT sz.ProduktID) AS LiczbaProduktow,
        SUM(sz.Ilosc) AS LaczmaSztuk,
        SUM(sz.Cena * sz.Ilosc) AS WartoscKoszyka,
        STRING_AGG(k.NazwaKategorii, ', ') WITHIN GROUP (ORDER BY k.NazwaKategorii) AS Kategorie
    FROM Zamowienia z
    INNER JOIN SzczegolyZamowienia sz ON z.ZamowienieID = sz.ZamowienieID
    INNER JOIN Produkty p ON sz.ProduktID = p.ProduktID
    INNER JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
    GROUP BY z.ZamowienieID, z.KlientID
)
SELECT 
    AVG(LiczbaProduktow) AS SredniaLiczbaProduktow,
    AVG(LaczmaSztuk) AS SredniaLiczbaSztuk,
    AVG(WartoscKoszyka) AS SredniaWartoscKoszyka,
    MIN(WartoscKoszyka) AS MinWartoscKoszyka,
    MAX(WartoscKoszyka) AS MaxWartoscKoszyka,
    STDEV(WartoscKoszyka) AS OdchylenieWartosci
FROM BasketAnalysis;

-- Najczęstsze kombinacje produktów
WITH ProductPairs AS (
    SELECT 
        sz1.ProduktID AS Produkt1,
        sz2.ProduktID AS Produkt2,
        COUNT(*) AS LiczbaWystapien
    FROM SzczegolyZamowienia sz1
    INNER JOIN SzczegolyZamowienia sz2 ON sz1.ZamowienieID = sz2.ZamowienieID AND sz1.ProduktID < sz2.ProduktID
    GROUP BY sz1.ProduktID, sz2.ProduktID
    HAVING COUNT(*) > 10
)
SELECT TOP 20
    p1.NazwaProduktu AS Produkt1,
    p2.NazwaProduktu AS Produkt2,
    pp.LiczbaWystapien,
    FORMAT(pp.LiczbaWystapien * 1.0 / (SELECT COUNT(DISTINCT ZamowienieID) FROM SzczegolyZamowienia), 'P') AS Support
FROM ProductPairs pp
INNER JOIN Produkty p1 ON pp.Produkt1 = p1.ProduktID
INNER JOIN Produkty p2 ON pp.Produkt2 = p2.ProduktID
ORDER BY pp.LiczbaWystapien DESC;

-- 4. Wskaźniki retencji
WITH MonthlyActivity AS (
    SELECT 
        k.KlientID,
        YEAR(z.DataZamowienia) AS Rok,
        MONTH(z.DataZamowienia) AS Miesiac,
        COUNT(z.ZamowienieID) AS LiczbaZamowien
    FROM Klienci k
    INNER JOIN Zamowienia z ON k.KlientID = z.KlientID
    GROUP BY k.KlientID, YEAR(z.DataZamowienia), MONTH(z.DataZamowienia)
),
CohortRetention AS (
    SELECT 
        m1.Rok AS RokStartu,
        m1.Miesiac AS MiesiacStartu,
        DATEDIFF(MONTH, DATEFROMPARTS(m1.Rok, m1.Miesiac, 1), DATEFROMPARTS(m2.Rok, m2.Miesiac, 1)) AS MiesiaceOdStartu,
        COUNT(DISTINCT m1.KlientID) AS KlienciStartowi,
        COUNT(DISTINCT m2.KlientID) AS KlienciAktywni
    FROM MonthlyActivity m1
    LEFT JOIN MonthlyActivity m2 ON m1.KlientID = m2.KlientID 
        AND DATEFROMPARTS(m2.Rok, m2.Miesiac, 1) >= DATEFROMPARTS(m1.Rok, m1.Miesiac, 1)
    GROUP BY m1.Rok, m1.Miesiac, DATEDIFF(MONTH, DATEFROMPARTS(m1.Rok, m1.Miesiac, 1), DATEFROMPARTS(m2.Rok, m2.Miesiac, 1))
)
SELECT 
    FORMAT(DATEFROMPARTS(RokStartu, MiesiacStartu, 1), 'yyyy-MM') AS Kohorta,
    MiesiaceOdStartu,
    KlienciStartowi,
    KlienciAktywni,
    FORMAT(KlienciAktywni * 1.0 / KlienciStartowi, 'P') AS WskaznikRetencji
FROM CohortRetention
WHERE MiesiaceOdStartu <= 12
ORDER BY RokStartu DESC, MiesiacStartu DESC, MiesiaceOdStartu;
```

### Zarządzanie magazynem

```sql
-- 1. Alerty o niskich stanach
CREATE VIEW vw_AlertyMagazynowe AS
WITH StanyKrytyczne AS (
    SELECT 
        p.ProduktID,
        p.NazwaProduktu,
        p.StanMagazynowy,
        p.MinimalnyStanMagazynowy,
        AVG(sz.Ilosc) AS SredniaSprzedazDzienna,
        p.StanMagazynowy / NULLIF(AVG(sz.Ilosc), 0) AS DniDoWyczerpania
    FROM Produkty p
    LEFT JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia >= DATEADD(DAY, -30, GETDATE())
    GROUP BY p.ProduktID, p.NazwaProduktu, p.StanMagazynowy, p.MinimalnyStanMagazynowy
)
SELECT 
    *,
    CASE 
        WHEN StanMagazynowy = 0 THEN 'BRAK TOWARU'
        WHEN StanMagazynowy < MinimalnyStanMagazynowy THEN 'KRYTYCZNY'
        WHEN DniDoWyczerpania < 7 THEN 'PILNY'
        WHEN DniDoWyczerpania < 14 THEN 'OSTRZEŻENIE'
        ELSE 'OK'
    END AS StatusAlertu,
    CEILING(SredniaSprzedazDzienna * 30 - StanMagazynowy) AS SugerowanaPandoZamowienia
FROM StanyKrytyczne
WHERE StanMagazynowy < MinimalnyStanMagazynowy OR DniDoWyczerpania < 14;

-- 2. Analiza rotacji towaru
WITH RotacjaTowaru AS (
    SELECT 
        p.ProduktID,
        p.NazwaProduktu,
        p.StanMagazynowy,
        p.Cena * p.StanMagazynowy AS WartoscMagazynowa,
        SUM(sz.Ilosc) AS SprzedaneIlosci,
        SUM(sz.Cena * sz.Ilosc) AS Przychod,
        COUNT(DISTINCT z.ZamowienieID) AS LiczbaZamowien,
        DATEDIFF(DAY, p.DataDodania, GETDATE()) AS DniWOfercie
    FROM Produkty p
    LEFT JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia >= DATEADD(YEAR, -1, GETDATE()) OR z.DataZamowienia IS NULL
    GROUP BY p.ProduktID, p.NazwaProduktu, p.StanMagazynowy, p.Cena, p.DataDodania
)
SELECT 
    *,
    CASE 
        WHEN SprzedaneIlosci IS NULL OR SprzedaneIlosci = 0 THEN 0
        ELSE SprzedaneIlosci * 1.0 / NULLIF(SprzedaneIlosci + StanMagazynowy, 0)
    END AS WskaznikRotacji,
    CASE 
        WHEN SprzedaneIlosci > 100 AND StanMagazynowy < 10 THEN 'Bestseller - domawiaj'
        WHEN SprzedaneIlosci > 50 THEN 'Dobra rotacja'
        WHEN SprzedaneIlosci > 10 THEN 'Średnia rotacja'
        WHEN SprzedaneIlosci > 0 THEN 'Niska rotacja'
        WHEN DniWOfercie > 180 THEN 'Zalega - przecena'
        ELSE 'Nowy produkt'
    END AS StatusRotacji
FROM RotacjaTowaru
ORDER BY WskaznikRotacji DESC;

-- 3. Produkty zalegające
SELECT 
    p.ProduktID,
    p.NazwaProduktu,
    p.StanMagazynowy,
    p.Cena,
    p.Cena * p.StanMagazynowy AS ZamrozonySkapital,
    COALESCE(MAX(z.DataZamowienia), p.DataDodania) AS OstatnieZamowienie,
    DATEDIFF(DAY, COALESCE(MAX(z.DataZamowienia), p.DataDodania), GETDATE()) AS DniBezSprzedazy,
    CASE 
        WHEN DATEDIFF(DAY, COALESCE(MAX(z.DataZamowienia), p.DataDodania), GETDATE()) > 365 THEN '50%'
        WHEN DATEDIFF(DAY, COALESCE(MAX(z.DataZamowienia), p.DataDodania), GETDATE()) > 180 THEN '30%'
        WHEN DATEDIFF(DAY, COALESCE(MAX(z.DataZamowienia), p.DataDodania), GETDATE()) > 90 THEN '20%'
        ELSE '0%'
    END AS SugerowanaObiniazka
FROM Produkty p
LEFT JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE p.StanMagazynowy > 0
GROUP BY p.ProduktID, p.NazwaProduktu, p.StanMagazynowy, p.Cena, p.DataDodania
HAVING DATEDIFF(DAY, COALESCE(MAX(z.DataZamowienia), p.DataDodania), GETDATE()) > 90
ORDER BY p.Cena * p.StanMagazynowy DESC;

-- 4. Prognozowanie zapotrzebowania
WITH SalesHistory AS (
    SELECT 
        p.ProduktID,
        p.NazwaProduktu,
        YEAR(z.DataZamowienia) AS Rok,
        MONTH(z.DataZamowienia) AS Miesiac,
        SUM(sz.Ilosc) AS Sprzedaz
    FROM Produkty p
    INNER JOIN SzczegolyZamowienia sz ON p.ProduktID = sz.ProduktID
    INNER JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
    WHERE z.DataZamowienia >= DATEADD(YEAR, -2, GETDATE())
    GROUP BY p.ProduktID, p.NazwaProduktu, YEAR(z.DataZamowienia), MONTH(z.DataZamowienia)
),
TrendAnalysis AS (
    SELECT 
        ProduktID,
        NazwaProduktu,
        AVG(Sprzedaz) AS SredniaSprzedaz,
        STDEV(Sprzedaz) AS OdchylenieSprzedazy,
        -- Trend liniowy
        (COUNT(*) * SUM(CAST(Rok * 12 + Miesiac AS FLOAT) * Sprzedaz) - SUM(CAST(Rok * 12 + Miesiac AS FLOAT)) * SUM(Sprzedaz)) /
        (COUNT(*) * SUM(POWER(CAST(Rok * 12 + Miesiac AS FLOAT), 2)) - POWER(SUM(CAST(Rok * 12 + Miesiac AS FLOAT)), 2)) AS Trend
    FROM SalesHistory
    GROUP BY ProduktID, NazwaProduktu
),
Forecast AS (
    SELECT 
        t.*,
        p.StanMagazynowy,
        p.MinimalnyStanMagazynowy,
        -- Prognoza na następny miesiąc
        SredniaSprzedaz + (Trend * 1) + (OdchylenieSprzedazy * 1.96) AS PrognozaNastepnyMiesiac,
        -- Prognoza na 3 miesiące
        (SredniaSprzedaz + (Trend * 1.5)) * 3 + (OdchylenieSprzedazy * 1.96 * SQRT(3)) AS Prognoza3Miesiace
    FROM TrendAnalysis t
    INNER JOIN Produkty p ON t.ProduktID = p.ProduktID
)
SELECT 
    *,
    CEILING(PrognozaNastepnyMiesiac - StanMagazynowy + MinimalnyStanMagazynowy) AS ZamowNatychmiast,
    CEILING(Prognoza3Miesiace - StanMagazynowy + MinimalnyStanMagazynowy) AS Zamow3Miesiace,
    CASE 
        WHEN StanMagazynowy < PrognozaNastepnyMiesiac THEN 'Zamów teraz'
        WHEN StanMagazynowy < Prognoza3Miesiace * 0.5 THEN 'Zaplanuj zamówienie'
        ELSE 'Wystarczający zapas'
    END AS Rekomendacja
FROM Forecast
WHERE SredniaSprzedaz > 0
ORDER BY ZamowNatychmiast DESC;
```

### Dodatkowe wyzwania - przykładowe rozwiązania

```sql
-- Wyzwanie 4: Generator danych testowych
CREATE PROCEDURE sp_GenerujDaneTestowe
    @LiczbaKlientow INT = 100,
    @LiczbaZamowien INT = 1000
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Generowanie klientów
    DECLARE @i INT = 1;
    WHILE @i <= @LiczbaKlientow
    BEGIN
        INSERT INTO Klienci (Imie, Nazwisko, Email, Telefon, DataRejestracji)
        VALUES (
            CHOOSE(ABS(CHECKSUM(NEWID())) % 10 + 1, 'Jan', 'Anna', 'Piotr', 'Maria', 'Krzysztof', 'Ewa', 'Andrzej', 'Katarzyna', 'Tomasz', 'Agnieszka'),
            CHOOSE(ABS(CHECKSUM(NEWID())) % 10 + 1, 'Kowalski', 'Nowak', 'Wiśniewski', 'Wójcik', 'Kowalczyk', 'Kamiński', 'Lewandowski', 'Zieliński', 'Szymański', 'Woźniak'),
            CONCAT('klient', @i, '@example.com'),
            CONCAT('', ABS(CHECKSUM(NEWID())) % 900000000 + 100000000),
            DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 730, GETDATE())
        );
        SET @i = @i + 1;
    END;
    
    -- Generowanie zamówień
    SET @i = 1;
    WHILE @i <= @LiczbaZamowien
    BEGIN
        DECLARE @KlientID INT = ABS(CHECKSUM(NEWID())) % @LiczbaKlientow + 1;
        DECLARE @DataZamowienia DATETIME = DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 365, GETDATE());
        
        INSERT INTO Zamowienia (KlientID, DataZamowienia, Status)
        VALUES (
            @KlientID,
            @DataZamowienia,
            CHOOSE(ABS(CHECKSUM(NEWID())) % 4 + 1, 'Nowe', 'W realizacji', 'Wysłane', 'Dostarczone')
        );
        
        -- Dodaj 1-5 pozycji do zamówienia
        DECLARE @j INT = 1;
        DECLARE @LiczbaPozycji INT = ABS(CHECKSUM(NEWID())) % 5 + 1;
        
        WHILE @j <= @LiczbaPozycji
        BEGIN
            INSERT INTO SzczegolyZamowienia (ZamowienieID, ProduktID, Ilosc, Cena)
            SELECT TOP 1
                SCOPE_IDENTITY(),
                ProduktID,
                ABS(CHECKSUM(NEWID())) % 5 + 1,
                Cena * (1 - (ABS(CHECKSUM(NEWID())) % 20) / 100.0) -- Losowy rabat 0-20%
            FROM Produkty
            ORDER BY NEWID();
            
            SET @j = @j + 1;
        END;
        
        SET @i = @i + 1;
    END;
    
    PRINT CONCAT('Wygenerowano ', @LiczbaKlientow, ' klientów i ', @LiczbaZamowien, ' zamówień');
END;
```

To kończy kompletny zestaw rozwiązań do wszystkich ćwiczeń kursu T-SQL!
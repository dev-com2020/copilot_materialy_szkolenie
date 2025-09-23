## Moduł 2: Funkcje i operatory w T‑SQL

### Funkcje daty i czasu
```sql
-- Bieżąca data/czas
SELECT GETDATE()      AS GetDateNow,
       SYSDATETIME()  AS SysDateTimeNow;

-- Różnica dni od złożenia zamówienia
SELECT z.ZamowienieId,
       z.DataZamowienia,
       DATEDIFF(DAY, z.DataZamowienia, CAST(GETDATE() AS date)) AS DniOdZamowienia
FROM dbo.Zamowienie AS z;

-- Ostatni dzień miesiąca dla daty zamówienia
SELECT z.ZamowienieId,
       EOMONTH(z.DataZamowienia) AS KoniecMiesiaca
FROM dbo.Zamowienie AS z;

-- Zamówienia z ostatnich 30 dni
SELECT z.*
FROM dbo.Zamowienie AS z
WHERE z.DataZamowienia >= DATEADD(DAY, -30, CAST(GETDATE() AS date));
```

### Funkcje tekstowe
```sql
-- Długość nazwy produktu
SELECT p.ProduktId, p.Nazwa, LEN(p.Nazwa) AS Dlugosc
FROM dbo.Produkt AS p;

-- Wyciąganie domeny z e‑maila (po @)
SELECT k.KlientId,
       k.Email,
       SUBSTRING(k.Email, CHARINDEX('@', k.Email) + 1, 255) AS Domena
FROM dbo.Klient AS k;

-- Normalizacja białych znaków i wielkości liter
SELECT UPPER(TRIM(p.Nazwa)) AS NazwaNorm
FROM dbo.Produkt AS p;

-- Wyszukiwanie wzorca w nazwie
SELECT p.*
FROM dbo.Produkt AS p
WHERE PATINDEX('%book%', LOWER(p.Nazwa)) > 0;
```

### Operatory i funkcje logiczne
```sql
-- Zastępowanie wartości NULL
SELECT k.KlientId,
       COALESCE(NULLIF(TRIM(k.Telefon), ''), N'brak') AS TelefonBezNull
FROM dbo.Klient AS k;

-- IIF – etykieta dla wartości zamówienia (wymaga prostego wyliczenia)
SELECT z.ZamowienieId,
       IIF(SUM(pz.Ilosc * pz.CenaNetto) > 500, N'Duże', N'Małe') AS Segment
FROM dbo.Zamowienie AS z
JOIN dbo.PozycjaZamowienia AS pz ON pz.ZamowienieId = z.ZamowienieId
GROUP BY z.ZamowienieId;

-- Łączenie warunków
SELECT *
FROM dbo.Produkt
WHERE (CenaNetto BETWEEN 50 AND 500) AND (KategoriaId IN (1,2,3));
```

W kolejnej części wykonaj zadania praktyczne w katalogu `exercises/`.


## Rozwiązania – Warsztaty T‑SQL

### Zadanie 1
```sql
SELECT p.ProduktId, p.Nazwa
FROM dbo.Produkt AS p
WHERE p.Nazwa LIKE N'S%'
ORDER BY p.Nazwa ASC;
```

### Zadanie 2
```sql
SELECT z.ZamowienieId, z.DataZamowienia
FROM dbo.Zamowienie AS z
WHERE z.DataZamowienia BETWEEN '2024-01-01' AND '2024-12-31';
```

### Zadanie 3
```sql
SELECT k.KlientId, k.Imie, k.Nazwisko
FROM dbo.Klient AS k
WHERE k.Telefon IS NULL;
```

### Zadanie 4
```sql
SELECT p.ProduktId, p.Nazwa, p.KategoriaId
FROM dbo.Produkt AS p
WHERE p.KategoriaId IN (1,2,3);
```

### Zadanie 5
```sql
SELECT TOP (5) p.ProduktId, p.Nazwa, p.CenaNetto
FROM dbo.Produkt AS p
ORDER BY p.CenaNetto DESC;
```

### Zadanie 6
```sql
SELECT p.ProduktId, p.Nazwa, p.CenaNetto,
  CASE
    WHEN p.CenaNetto < 50 THEN N'Tani'
    WHEN p.CenaNetto <= 500 THEN N'Średni'
    ELSE N'Drogi'
  END AS PrzedzialCenowy
FROM dbo.Produkt AS p;
```

### Zadanie 7
```sql
SELECT DISTINCT k.Miasto
FROM dbo.Klient AS k
ORDER BY k.Miasto;
```

### Zadanie 8
```sql
SELECT z.ZamowienieId,
       DATEDIFF(DAY, z.DataZamowienia, CAST(GETDATE() AS date)) AS DniOdZamowienia
FROM dbo.Zamowienie AS z;
```

### Zadanie 9
```sql
SELECT p.ProduktId, UPPER(TRIM(p.Nazwa)) AS NazwaNorm
FROM dbo.Produkt AS p;
```

### Zadanie 10
```sql
SELECT z.ZamowienieId,
       IIF(SUM(pz.Ilosc * pz.CenaNetto) > 500, N'Duże', N'Małe') AS Segment
FROM dbo.Zamowienie AS z
JOIN dbo.PozycjaZamowienia AS pz ON pz.ZamowienieId = z.ZamowienieId
GROUP BY z.ZamowienieId;
```


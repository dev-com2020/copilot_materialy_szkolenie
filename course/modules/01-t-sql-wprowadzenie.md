## Moduł 1: Wprowadzenie do T‑SQL – filtrowanie, sortowanie, ograniczanie wyników

W tym module poznasz podstawowe klauzule i konstrukcje T‑SQL na przykładzie bazy `KursSQL` (tabele: `Klient`, `Produkt`, `Kategoria`, `Zamowienie`, `PozycjaZamowienia`).

### WHERE – warunki ograniczające
- LIKE: dopasowanie wzorca (np. nazwy produktów zaczynające się od litery „S”) 
```sql
SELECT p.ProduktId, p.Nazwa
FROM dbo.Produkt AS p
WHERE p.Nazwa LIKE N'S%';
```

- BETWEEN … AND: zakresy (np. zamówienia z 2024 roku)
```sql
SELECT z.ZamowienieId, z.DataZamowienia
FROM dbo.Zamowienie AS z
WHERE z.DataZamowienia BETWEEN '2024-01-01' AND '2024-12-31';
```

- IS NULL: wartości puste (np. klienci bez numeru telefonu)
```sql
SELECT k.KlientId, k.Imie, k.Nazwisko
FROM dbo.Klient AS k
WHERE k.Telefon IS NULL;
```

- IN: wielowartościowe dopasowanie (np. wybrane kategorie)
```sql
SELECT p.ProduktId, p.Nazwa
FROM dbo.Produkt AS p
WHERE p.KategoriaId IN (1, 2, 3);
```

### ORDER BY – sortowanie wyników
```sql
SELECT p.ProduktId, p.Nazwa, p.CenaNetto
FROM dbo.Produkt AS p
ORDER BY p.CenaNetto DESC, p.Nazwa ASC;
```

### TOP – ograniczanie liczby wierszy
```sql
SELECT TOP (5) p.ProduktId, p.Nazwa, p.CenaNetto
FROM dbo.Produkt AS p
ORDER BY p.CenaNetto DESC;
```

### CASE – logika warunkowa w SELECT
```sql
SELECT
  p.ProduktId,
  p.Nazwa,
  p.CenaNetto,
  CASE
    WHEN p.CenaNetto < 50    THEN N'Tani'
    WHEN p.CenaNetto <= 500  THEN N'Średni'
    ELSE N'Drogi'
  END AS PrzedzialCenowy
FROM dbo.Produkt AS p;
```

### DISTINCT – usuwanie duplikatów
```sql
SELECT DISTINCT k.Miasto
FROM dbo.Klient AS k
ORDER BY k.Miasto;
```

Przećwicz te konstrukcje na danych z `sql/sample_seed.sql`, a następnie przejdź do modułu 2.


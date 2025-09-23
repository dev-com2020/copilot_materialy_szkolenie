## Ćwiczenia T-SQL

Wszystkie zadania bazują na tabelach `Customers`, `Orders`, `OrderItems`, `Products` z bazy `SampleStore` (schemat i dane startowe w `sample_db.sql`).

### 1. Podstawy SELECT
- Wyświetl wszystkie kolumny z tabeli `Products`.
- Wyświetl tylko `ProductName` i `UnitPrice` z tabeli `Products`.

### 2. Warunki WHERE
- Produkty o cenie między 50 a 200 (użyj BETWEEN ... AND).
- Klienci z miast: Warszawa, Kraków, Wrocław (użyj IN).
- Zamówienia bez daty wysyłki (użyj IS NULL).
- Produkty, których nazwa zaczyna się na 'Pro' (użyj LIKE 'Pro%').

### 3. Sortowanie ORDER BY
- Posortuj produkty malejąco po `UnitPrice`.
- Posortuj klientów rosnąco po `City`, a następnie malejąco po `CustomerName`.

### 4. Ograniczanie TOP
- Pobierz 5 najdroższych produktów (TOP 5).
- Pobierz 10% najtańszych produktów (TOP 10 PERCENT) i pozwól remisom (WITH TIES).

### 5. CASE w projekcji
- Dodaj kolumnę `PriceCategory`: `"Drogi"` gdy `UnitPrice` >= 200, `"Średni"` gdy 100-199.99, w przeciwnym razie `"Tani"`.
- W tabeli `Orders` dodaj kolumnę `StatusText`: `"Wysłane"` gdy `ShippedDate` niepuste, inaczej `"W trakcie"`.

### 6. DISTINCT
- Lista unikalnych miast klientów.
- Unikalne lata z kolumny `OrderDate` (podpowiedź: funkcje daty).

### 7. Funkcje daty i czasu
- Policz liczbę dni między `OrderDate` a `ShippedDate` jako `LeadTimeDays` (DATEDIFF).
- Zwróć zamówienia z ostatnich 30 dni (DATEADD / GETDATE).

### 8. Funkcje tekstowe
- Zwróć `ProductCode` i trzy pierwsze litery `ProductName` jako `Prefix` (LEFT).
- Zwróć `ProductName` bez spacji wiodących/końcowych (TRIM) i z zamianą spacji na `-` (REPLACE).
- Zwróć pozycje, gdzie `ProductName` zawiera `"Pro"` oraz pozycję startową wzorca (CHARINDEX).

### 9. Funkcje logiczne
- Zwróć `ISNULL(ShippedDate, OrderDate)` jako `EffectiveDate`.
- Użyj `COALESCE(ShippedDate, OrderDate, GETDATE())` i porównaj z poprzednim wynikiem.

### 10. Zapytania z łączeniami (bonus)
- Zwróć listę zamówień z sumą wartości (JOIN Orders -> OrderItems -> Products, suma `Quantity * UnitPrice`).
- Zwróć 3 klientów z największą wartością wszystkich zamówień.

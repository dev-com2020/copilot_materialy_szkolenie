# Kurs T-SQL - Materiały Szkoleniowe

## Spis treści
1. [Język T-SQL - Podstawowe konstrukcje](#1-język-t-sql---podstawowe-konstrukcje)
2. [Funkcje i operatory w T-SQL](#2-funkcje-i-operatory-w-t-sql)
3. [Baza danych przykładowa](#3-baza-danych-przykładowa)

---

## 1. Język T-SQL - Podstawowe konstrukcje

### 1.1 Warunki ograniczające

#### LIKE - Wyszukiwanie wzorców
Operator `LIKE` służy do wyszukiwania danych według określonych wzorców.

**Symbole wieloznaczne:**
- `%` - reprezentuje zero lub więcej znaków
- `_` - reprezentuje dokładnie jeden znak
- `[]` - reprezentuje dowolny znak z podanego zakresu
- `[^]` - reprezentuje dowolny znak poza podanym zakresem

**Przykłady:**
```sql
-- Znajdź wszystkich klientów, których nazwisko zaczyna się na 'K'
SELECT * FROM Klienci WHERE Nazwisko LIKE 'K%';

-- Znajdź produkty zawierające słowo 'laptop'
SELECT * FROM Produkty WHERE Nazwa LIKE '%laptop%';

-- Znajdź klientów z nazwiskami 5-literowymi zaczynającymi się na 'A'
SELECT * FROM Klienci WHERE Nazwisko LIKE 'A____';
```

#### BETWEEN...AND - Zakres wartości
Operator `BETWEEN` sprawdza czy wartość mieści się w określonym zakresie (włącznie z granicami).

**Przykłady:**
```sql
-- Znajdź produkty w cenie od 100 do 500
SELECT * FROM Produkty WHERE Cena BETWEEN 100 AND 500;

-- Znajdź zamówienia z ostatniego miesiąca
SELECT * FROM Zamowienia 
WHERE DataZamowienia BETWEEN '2024-01-01' AND '2024-01-31';
```

#### IS NULL / IS NOT NULL - Sprawdzanie wartości NULL
Sprawdza czy pole zawiera wartość NULL (pustą).

**Przykłady:**
```sql
-- Znajdź klientów bez podanego telefonu
SELECT * FROM Klienci WHERE Telefon IS NULL;

-- Znajdź klientów z podanym emailem
SELECT * FROM Klienci WHERE Email IS NOT NULL;
```

#### IN - Lista wartości
Sprawdza czy wartość znajduje się na podanej liście.

**Przykłady:**
```sql
-- Znajdź produkty z określonych kategorii
SELECT * FROM Produkty WHERE KategoriaID IN (1, 3, 5);

-- Znajdź klientów z określonych miast
SELECT * FROM Klienci WHERE Miasto IN ('Warszawa', 'Kraków', 'Gdańsk');
```

### 1.2 Klauzula ORDER BY - Sortowanie danych

`ORDER BY` służy do sortowania wyników zapytania.

**Składnia:**
```sql
SELECT kolumny FROM tabela ORDER BY kolumna [ASC|DESC];
```

**Przykłady:**
```sql
-- Sortowanie rosnące (domyślne)
SELECT * FROM Produkty ORDER BY Cena;

-- Sortowanie malejące
SELECT * FROM Produkty ORDER BY Cena DESC;

-- Sortowanie po wielu kolumnach
SELECT * FROM Klienci ORDER BY Miasto ASC, Nazwisko DESC;

-- Sortowanie po numerze kolumny
SELECT Nazwa, Cena FROM Produkty ORDER BY 2 DESC;
```

### 1.3 Klauzula TOP - Ograniczanie liczby wyników

`TOP` ogranicza liczbę zwracanych rekordów.

**Składnia:**
```sql
SELECT TOP n kolumny FROM tabela;
SELECT TOP n PERCENT kolumny FROM tabela;
```

**Przykłady:**
```sql
-- 10 najdroższych produktów
SELECT TOP 10 * FROM Produkty ORDER BY Cena DESC;

-- 25% wszystkich klientów
SELECT TOP 25 PERCENT * FROM Klienci;

-- TOP z powiązaniami (WITH TIES)
SELECT TOP 5 WITH TIES * FROM Produkty ORDER BY Cena DESC;
```

### 1.4 Instrukcja CASE - Wyrażenia warunkowe

`CASE` pozwala na tworzenie wyrażeń warunkowych w zapytaniach.

**Składnia:**
```sql
-- Forma prosta
CASE wyrażenie
    WHEN wartość1 THEN wynik1
    WHEN wartość2 THEN wynik2
    ELSE wynik_domyślny
END

-- Forma wyszukująca
CASE
    WHEN warunek1 THEN wynik1
    WHEN warunek2 THEN wynik2
    ELSE wynik_domyślny
END
```

**Przykłady:**
```sql
-- Klasyfikacja produktów według ceny
SELECT Nazwa, Cena,
    CASE 
        WHEN Cena < 100 THEN 'Tani'
        WHEN Cena BETWEEN 100 AND 500 THEN 'Średni'
        ELSE 'Drogi'
    END AS KategoriaCenowa
FROM Produkty;

-- Forma prosta CASE
SELECT KlientID, Status,
    CASE Status
        WHEN 'A' THEN 'Aktywny'
        WHEN 'N' THEN 'Nieaktywny'
        ELSE 'Nieznany'
    END AS StatusOpis
FROM Klienci;
```

### 1.5 Modyfikator DISTINCT - Unikalne wartości

`DISTINCT` eliminuje duplikaty z wyników zapytania.

**Przykłady:**
```sql
-- Unikalne miasta klientów
SELECT DISTINCT Miasto FROM Klienci;

-- Unikalne kombinacje miasto-województwo
SELECT DISTINCT Miasto, Wojewodztwo FROM Klienci;

-- Liczba unikalnych kategorii
SELECT COUNT(DISTINCT KategoriaID) AS LiczbaKategorii FROM Produkty;
```

---

## 2. Funkcje i operatory w T-SQL

### 2.1 Funkcje operujące na datach i czasie

#### Podstawowe funkcje dat
```sql
-- Bieżąca data i czas
SELECT GETDATE() AS AktualnyCzas;
SELECT SYSDATETIME() AS AktualnyDokładnyCzas;

-- Elementy daty
SELECT 
    YEAR(GETDATE()) AS Rok,
    MONTH(GETDATE()) AS Miesiąc,
    DAY(GETDATE()) AS Dzień,
    DATEPART(quarter, GETDATE()) AS Kwartał;
```

#### Formatowanie dat
```sql
-- FORMAT (SQL Server 2012+)
SELECT FORMAT(GETDATE(), 'yyyy-MM-dd') AS DataISO;
SELECT FORMAT(GETDATE(), 'dd/MM/yyyy') AS DataPL;

-- CONVERT
SELECT CONVERT(varchar, GETDATE(), 120) AS DataISO; -- yyyy-mm-dd hh:mi:ss
SELECT CONVERT(varchar, GETDATE(), 104) AS DataPL;  -- dd.mm.yyyy
```

#### Operacje na datach
```sql
-- Dodawanie/odejmowanie
SELECT DATEADD(day, 30, GETDATE()) AS Za30Dni;
SELECT DATEADD(month, -6, GETDATE()) AS 6MiesięcyTemu;

-- Różnica między datami
SELECT DATEDIFF(day, '2024-01-01', GETDATE()) AS DniOdNowegoRoku;
SELECT DATEDIFF(year, DataUrodzenia, GETDATE()) AS Wiek FROM Klienci;

-- Nazwa miesiąca/dnia
SELECT DATENAME(month, GETDATE()) AS NazwaMiesiąca;
SELECT DATENAME(weekday, GETDATE()) AS NazwaDnia;
```

### 2.2 Funkcje operujące na tekście

#### Podstawowe funkcje tekstowe
```sql
-- Długość tekstu
SELECT LEN('Hello World') AS Długość; -- Wynik: 11

-- Wielkie/małe litery
SELECT UPPER('hello world') AS Wielkie; -- HELLO WORLD
SELECT LOWER('HELLO WORLD') AS Małe;    -- hello world

-- Usuwanie spacji
SELECT LTRIM('  tekst  ') AS BezLewychSpacji;   -- 'tekst  '
SELECT RTRIM('  tekst  ') AS BezPrawychSpacji;  -- '  tekst'
SELECT TRIM('  tekst  ') AS BezSpacji;          -- 'tekst' (SQL 2017+)
```

#### Manipulacja tekstu
```sql
-- Wycinanie fragmentów
SELECT SUBSTRING('Hello World', 1, 5) AS Fragment; -- 'Hello'
SELECT LEFT('Hello World', 5) AS Lewe5;            -- 'Hello'
SELECT RIGHT('Hello World', 5) AS Prawe5;          -- 'World'

-- Zastępowanie tekstu
SELECT REPLACE('Hello World', 'World', 'SQL') AS Zastąpiony; -- 'Hello SQL'

-- Łączenie tekstów
SELECT CONCAT('Hello', ' ', 'World') AS Połączony; -- 'Hello World'
SELECT 'Hello' + ' ' + 'World' AS PołączonyPlus;   -- 'Hello World'
```

#### Wyszukiwanie w tekście
```sql
-- Pozycja podciągu
SELECT CHARINDEX('World', 'Hello World') AS Pozycja; -- 7
SELECT PATINDEX('%[0-9]%', 'Test123') AS PierwszaCyfraPoz; -- 5

-- Odwracanie tekstu
SELECT REVERSE('Hello') AS Odwrócony; -- 'olleH'
```

### 2.3 Funkcje i operatory logiczne

#### Operatory porównania
```sql
-- Podstawowe operatory
SELECT * FROM Produkty WHERE Cena = 100;    -- równe
SELECT * FROM Produkty WHERE Cena <> 100;   -- różne od
SELECT * FROM Produkty WHERE Cena > 100;    -- większe
SELECT * FROM Produkty WHERE Cena >= 100;   -- większe lub równe
SELECT * FROM Produkty WHERE Cena < 100;    -- mniejsze
SELECT * FROM Produkty WHERE Cena <= 100;   -- mniejsze lub równe
```

#### Operatory logiczne
```sql
-- AND - oba warunki muszą być spełnione
SELECT * FROM Produkty WHERE Cena > 100 AND KategoriaID = 1;

-- OR - przynajmniej jeden warunek musi być spełniony
SELECT * FROM Produkty WHERE Cena > 1000 OR KategoriaID = 5;

-- NOT - negacja warunku
SELECT * FROM Produkty WHERE NOT (Cena > 1000);
```

#### Funkcje sprawdzające
```sql
-- ISNULL - zastępowanie NULL
SELECT Nazwa, ISNULL(Opis, 'Brak opisu') AS OpisProdukt FROM Produkty;

-- COALESCE - pierwsza nie-NULL wartość
SELECT COALESCE(Telefon1, Telefon2, 'Brak telefonu') AS Kontakt FROM Klienci;

-- NULLIF - zwraca NULL jeśli wartości są równe
SELECT NULLIF(Cena, 0) AS CenaLubNull FROM Produkty;

-- IIF - prosty warunek (SQL 2012+)
SELECT Nazwa, IIF(Cena > 500, 'Drogi', 'Tani') AS Kategoria FROM Produkty;
```

---

## 3. Baza danych przykładowa

Zobacz pliki:
- `create_database.sql` - skrypt tworzący strukturę bazy danych
- `insert_sample_data.sql` - skrypt wstawiający przykładowe dane
- `database_setup_instructions.md` - instrukcje instalacji i konfiguracji
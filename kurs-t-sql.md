# Kurs T-SQL - Materiały szkoleniowe

## Spis treści
1. [Język T-SQL - Podstawy](#1-język-t-sql---podstawy)
2. [Funkcje i operatory w T-SQL](#2-funkcje-i-operatory-w-t-sql)
3. [Przykładowa baza danych](#3-przykładowa-baza-danych)

---

## 1. Język T-SQL - Podstawy

### 1.1 Warunki ograniczające

#### LIKE - wyszukiwanie wzorców
Operator `LIKE` służy do wyszukiwania wzorców w danych tekstowych.

**Symbole wieloznaczne:**
- `%` - zastępuje dowolną liczbę znaków (w tym zero)
- `_` - zastępuje dokładnie jeden znak
- `[]` - definiuje zestaw znaków
- `[^]` - neguje zestaw znaków

**Przykłady:**
```sql
-- Znajdź wszystkich pracowników, których nazwisko zaczyna się na 'K'
SELECT * FROM Pracownicy WHERE Nazwisko LIKE 'K%';

-- Znajdź produkty zawierające słowo 'laptop' w nazwie
SELECT * FROM Produkty WHERE NazwaProduktu LIKE '%laptop%';

-- Znajdź kody pocztowe w formacie XX-XXX
SELECT * FROM Adresy WHERE KodPocztowy LIKE '__-___';

-- Znajdź nazwiska zaczynające się od A, B lub C
SELECT * FROM Pracownicy WHERE Nazwisko LIKE '[ABC]%';

-- Znajdź nazwiska NIE zaczynające się od A-M
SELECT * FROM Pracownicy WHERE Nazwisko LIKE '[^A-M]%';
```

#### BETWEEN ... AND - przedziały wartości
Operator `BETWEEN` służy do wybierania wartości z określonego przedziału (włącznie z granicami).

**Przykłady:**
```sql
-- Znajdź zamówienia z okresu od 1 stycznia do 31 marca 2024
SELECT * FROM Zamowienia 
WHERE DataZamowienia BETWEEN '2024-01-01' AND '2024-03-31';

-- Znajdź produkty w przedziale cenowym 100-500 zł
SELECT * FROM Produkty 
WHERE Cena BETWEEN 100 AND 500;

-- Znajdź pracowników w wieku 25-35 lat
SELECT * FROM Pracownicy 
WHERE DATEDIFF(YEAR, DataUrodzenia, GETDATE()) BETWEEN 25 AND 35;

-- Negacja - produkty poza przedziałem
SELECT * FROM Produkty 
WHERE Cena NOT BETWEEN 100 AND 500;
```

#### IS NULL - wartości puste
Operator `IS NULL` służy do sprawdzania wartości NULL (brak danych).

**Przykłady:**
```sql
-- Znajdź pracowników bez przypisanego managera
SELECT * FROM Pracownicy WHERE ManagerID IS NULL;

-- Znajdź klientów bez numeru telefonu
SELECT * FROM Klienci WHERE Telefon IS NULL;

-- Znajdź produkty z uzupełnioną ceną (nie NULL)
SELECT * FROM Produkty WHERE Cena IS NOT NULL;

-- Połączenie z innymi warunkami
SELECT * FROM Zamowienia 
WHERE DataRealizacji IS NULL AND DataZamowienia < DATEADD(DAY, -7, GETDATE());
```

#### IN - lista wartości
Operator `IN` pozwala sprawdzić, czy wartość znajduje się na liście.

**Przykłady:**
```sql
-- Znajdź zamówienia z wybranych miast
SELECT * FROM Zamowienia 
WHERE Miasto IN ('Warszawa', 'Kraków', 'Gdańsk');

-- Znajdź produkty z określonych kategorii
SELECT * FROM Produkty 
WHERE KategoriaID IN (1, 3, 5, 7);

-- Użycie podzapytania
SELECT * FROM Pracownicy 
WHERE DepartamentID IN (
    SELECT DepartamentID FROM Departamenty WHERE Lokalizacja = 'Warszawa'
);

-- Negacja - produkty spoza listy kategorii
SELECT * FROM Produkty 
WHERE KategoriaID NOT IN (2, 4, 6);
```

### 1.2 Klauzula ORDER BY - sortowanie danych

Klauzula `ORDER BY` służy do sortowania wyników zapytania.

**Składnia:**
```sql
SELECT kolumny FROM tabela
ORDER BY kolumna1 [ASC|DESC], kolumna2 [ASC|DESC], ...
```

**Przykłady:**
```sql
-- Sortowanie rosnące (domyślne)
SELECT * FROM Pracownicy ORDER BY Nazwisko;

-- Sortowanie malejące
SELECT * FROM Produkty ORDER BY Cena DESC;

-- Sortowanie po wielu kolumnach
SELECT * FROM Pracownicy 
ORDER BY Departament ASC, Wynagrodzenie DESC;

-- Sortowanie po numerze kolumny
SELECT Nazwisko, Imie, Wynagrodzenie FROM Pracownicy 
ORDER BY 3 DESC;

-- Sortowanie po wyrażeniu
SELECT *, Cena * Ilosc AS Wartosc FROM SzczegolyZamowienia
ORDER BY Cena * Ilosc DESC;

-- Sortowanie z NULL na końcu
SELECT * FROM Pracownicy 
ORDER BY CASE WHEN ManagerID IS NULL THEN 1 ELSE 0 END, Nazwisko;
```

### 1.3 Klauzula TOP - ograniczanie liczby wyników

Klauzula `TOP` w T-SQL ogranicza liczbę zwracanych wierszy.

**Składnia:**
```sql
SELECT TOP (liczba | procent) [WITH TIES] kolumny 
FROM tabela
[ORDER BY ...]
```

**Przykłady:**
```sql
-- 10 najdroższych produktów
SELECT TOP 10 * FROM Produkty ORDER BY Cena DESC;

-- 5 najnowszych zamówień
SELECT TOP 5 * FROM Zamowienia ORDER BY DataZamowienia DESC;

-- 20% najlepiej zarabiających pracowników
SELECT TOP 20 PERCENT * FROM Pracownicy ORDER BY Wynagrodzenie DESC;

-- WITH TIES - uwzględnia remisy
SELECT TOP 3 WITH TIES * FROM Pracownicy 
ORDER BY Wynagrodzenie DESC;

-- TOP z wyrażeniem
DECLARE @liczba INT = 15;
SELECT TOP (@liczba) * FROM Produkty ORDER BY NazwaProduktu;

-- TOP w podzapytaniu
SELECT * FROM Kategorie WHERE KategoriaID IN (
    SELECT TOP 3 KategoriaID FROM Produkty 
    GROUP BY KategoriaID 
    ORDER BY COUNT(*) DESC
);
```

### 1.4 Instrukcja CASE w zapytaniach

Instrukcja `CASE` pozwala na warunkowe zwracanie wartości.

**Dwa typy CASE:**
1. **Simple CASE** - porównuje wyrażenie z listą wartości
2. **Searched CASE** - sprawdza warunki logiczne

**Przykłady:**
```sql
-- Simple CASE
SELECT 
    NazwaProduktu,
    Cena,
    CASE KategoriaID
        WHEN 1 THEN 'Elektronika'
        WHEN 2 THEN 'Odzież'
        WHEN 3 THEN 'Książki'
        ELSE 'Inne'
    END AS NazwaKategorii
FROM Produkty;

-- Searched CASE
SELECT 
    Imie,
    Nazwisko,
    Wynagrodzenie,
    CASE 
        WHEN Wynagrodzenie < 3000 THEN 'Niskie'
        WHEN Wynagrodzenie BETWEEN 3000 AND 6000 THEN 'Średnie'
        WHEN Wynagrodzenie > 6000 THEN 'Wysokie'
        ELSE 'Brak danych'
    END AS PoziomWynagrodzenia
FROM Pracownicy;

-- CASE w ORDER BY
SELECT * FROM Zamowienia
ORDER BY 
    CASE 
        WHEN Status = 'Pilne' THEN 1
        WHEN Status = 'Normalne' THEN 2
        ELSE 3
    END;

-- CASE w WHERE
SELECT * FROM Produkty
WHERE Cena > CASE 
    WHEN KategoriaID = 1 THEN 1000
    WHEN KategoriaID = 2 THEN 500
    ELSE 100
END;

-- Zagnieżdżone CASE
SELECT 
    NazwaProduktu,
    StanMagazynowy,
    CASE 
        WHEN StanMagazynowy = 0 THEN 'Brak'
        WHEN StanMagazynowy < 10 THEN 
            CASE 
                WHEN Cena > 1000 THEN 'Krytyczny - produkt drogi'
                ELSE 'Niski stan'
            END
        ELSE 'Wystarczający'
    END AS StatusMagazynowy
FROM Produkty;
```

### 1.5 Modyfikator DISTINCT

`DISTINCT` eliminuje duplikaty z wyników zapytania.

**Przykłady:**
```sql
-- Unikalne miasta klientów
SELECT DISTINCT Miasto FROM Klienci ORDER BY Miasto;

-- Unikalne kombinacje miasto-kraj
SELECT DISTINCT Miasto, Kraj FROM Klienci ORDER BY Kraj, Miasto;

-- Liczba unikalnych miast
SELECT COUNT(DISTINCT Miasto) AS LiczbaMiast FROM Klienci;

-- DISTINCT z NULL
SELECT DISTINCT ManagerID FROM Pracownicy;

-- Porównanie z GROUP BY
-- Te dwa zapytania dają ten sam wynik:
SELECT DISTINCT KategoriaID FROM Produkty;
SELECT KategoriaID FROM Produkty GROUP BY KategoriaID;

-- DISTINCT w funkcjach agregujących
SELECT 
    COUNT(*) AS WszystkieZamowienia,
    COUNT(DISTINCT KlientID) AS UnikalniKlienci
FROM Zamowienia;

-- TOP z DISTINCT
SELECT TOP 5 DISTINCT Miasto 
FROM Klienci 
ORDER BY Miasto;
```

---

## 2. Funkcje i operatory w T-SQL

### 2.1 Funkcje operujące na datach i czasie

#### Funkcje pobierające bieżącą datę i czas
```sql
-- Bieżąca data i czas
SELECT GETDATE() AS TerazDateTime;
SELECT CURRENT_TIMESTAMP AS TerazDateTime2;
SELECT SYSDATETIME() AS TerazDateTime2Precyzyjny;

-- Tylko data
SELECT CAST(GETDATE() AS DATE) AS DzisiejszaData;

-- Tylko czas
SELECT CAST(GETDATE() AS TIME) AS ObecnyCzas;
```

#### Funkcje wyodrębniające części daty
```sql
-- DATEPART i składowe daty
SELECT 
    DATEPART(YEAR, GETDATE()) AS Rok,
    DATEPART(MONTH, GETDATE()) AS Miesiac,
    DATEPART(DAY, GETDATE()) AS Dzien,
    DATEPART(HOUR, GETDATE()) AS Godzina,
    DATEPART(MINUTE, GETDATE()) AS Minuta,
    DATEPART(SECOND, GETDATE()) AS Sekunda,
    DATEPART(WEEKDAY, GETDATE()) AS DzienTygodnia,
    DATEPART(WEEK, GETDATE()) AS TydzienRoku,
    DATEPART(DAYOFYEAR, GETDATE()) AS DzienRoku;

-- Alternatywne funkcje
SELECT 
    YEAR(GETDATE()) AS Rok,
    MONTH(GETDATE()) AS Miesiac,
    DAY(GETDATE()) AS Dzien;

-- DATENAME - zwraca nazwę
SELECT 
    DATENAME(MONTH, GETDATE()) AS NazwaMiesiaca,
    DATENAME(WEEKDAY, GETDATE()) AS NazwaDniaTygodnia;
```

#### Arytmetyka dat
```sql
-- DATEADD - dodawanie/odejmowanie
SELECT 
    DATEADD(DAY, 7, GETDATE()) AS ZaTydzien,
    DATEADD(MONTH, -1, GETDATE()) AS MiesiacTemu,
    DATEADD(YEAR, 1, GETDATE()) AS ZaRok,
    DATEADD(HOUR, 3, GETDATE()) AS Za3Godziny;

-- DATEDIFF - różnica między datami
SELECT 
    DATEDIFF(DAY, '2024-01-01', '2024-12-31') AS DniWRoku,
    DATEDIFF(MONTH, '2024-01-01', '2024-12-31') AS MiesiecyWRoku,
    DATEDIFF(YEAR, '2000-01-01', GETDATE()) AS LatOd2000;

-- Obliczanie wieku
SELECT 
    Imie,
    Nazwisko,
    DataUrodzenia,
    DATEDIFF(YEAR, DataUrodzenia, GETDATE()) AS Wiek
FROM Pracownicy;

-- EOMONTH - ostatni dzień miesiąca
SELECT 
    EOMONTH(GETDATE()) AS OstatniDzienMiesiaca,
    EOMONTH(GETDATE(), -1) AS OstatniDzienPoprzedniegoMiesiaca,
    EOMONTH(GETDATE(), 1) AS OstatniDzienNastepnegoMiesiaca;
```

#### Formatowanie dat
```sql
-- FORMAT (SQL Server 2012+)
SELECT 
    FORMAT(GETDATE(), 'dd-MM-yyyy') AS DataPL,
    FORMAT(GETDATE(), 'yyyy/MM/dd') AS DataJP,
    FORMAT(GETDATE(), 'dddd, dd MMMM yyyy', 'pl-PL') AS DataPelna,
    FORMAT(GETDATE(), 'HH:mm:ss') AS Czas24h,
    FORMAT(GETDATE(), 'hh:mm tt') AS Czas12h;

-- CONVERT ze stylami
SELECT 
    CONVERT(VARCHAR, GETDATE(), 103) AS DDMMYYYY,
    CONVERT(VARCHAR, GETDATE(), 104) AS DDMMYYYY_z_kropkami,
    CONVERT(VARCHAR, GETDATE(), 120) AS ISO_Format;
```

### 2.2 Funkcje i operatory operujące na tekście

#### Podstawowe funkcje tekstowe
```sql
-- Długość tekstu
SELECT 
    LEN('Hello World') AS Dlugosc,
    LEN('Hello World   ') AS DlugoscBezSpacji,
    DATALENGTH('Hello World') AS RozmiarWBajtach;

-- Zmiana wielkości liter
SELECT 
    UPPER('Hello World') AS Wielkie,
    LOWER('Hello World') AS Male,
    UPPER(Nazwisko) AS NazwiskoWielkie
FROM Pracownicy;

-- Usuwanie spacji
SELECT 
    LTRIM('   Hello') AS BezSpacjiZLewej,
    RTRIM('Hello   ') AS BezSpacjiZPrawej,
    TRIM('  Hello  ') AS BezSpacjiZObuStron;
```

#### Wycinanie i łączenie tekstów
```sql
-- SUBSTRING
SELECT 
    SUBSTRING('Hello World', 1, 5) AS Pierwsze5,
    SUBSTRING('Hello World', 7, 5) AS Od7Pozycji,
    SUBSTRING(Email, 1, CHARINDEX('@', Email) - 1) AS NazwaUzytkownika
FROM Uzytkownicy;

-- LEFT i RIGHT
SELECT 
    LEFT('Hello World', 5) AS Pierwsze5,
    RIGHT('Hello World', 5) AS Ostatnie5,
    LEFT(KodPocztowy, 2) AS Prefix
FROM Adresy;

-- Łączenie tekstów
SELECT 
    'Hello' + ' ' + 'World' AS Polaczone,
    CONCAT('Hello', ' ', 'World') AS PolaczoneCONCAT,
    CONCAT(Imie, ' ', Nazwisko) AS PelneImie,
    CONCAT_WS(' ', Imie, DrugieImie, Nazwisko) AS PelneImieZSeparatorem
FROM Pracownicy;
```

#### Wyszukiwanie i zamiana
```sql
-- CHARINDEX i PATINDEX
SELECT 
    CHARINDEX('World', 'Hello World') AS PozycjaWorld,
    CHARINDEX('@', Email) AS PozycjaMalpy,
    PATINDEX('%[0-9]%', 'ABC123DEF') AS PierwszaCyfra
FROM Uzytkownicy;

-- REPLACE
SELECT 
    REPLACE('Hello World', 'World', 'SQL') AS Zamienione,
    REPLACE(Telefon, '-', '') AS TelefonBezMyslnikow,
    REPLACE(REPLACE(Tekst, CHAR(13), ''), CHAR(10), ' ') AS BezNowychLinii
FROM Kontakty;

-- STUFF - wstawia tekst w określone miejsce
SELECT 
    STUFF('Hello World', 7, 5, 'SQL Server') AS Wstawione,
    STUFF(Telefon, 4, 0, '-') AS TelefonZMyslnikiem
FROM Kontakty;
```

#### Zaawansowane operacje na tekście
```sql
-- REVERSE
SELECT REVERSE('Hello World') AS Odwrocone;

-- REPLICATE
SELECT REPLICATE('*', 10) AS DziesiecGwiazdek;

-- STRING_SPLIT (SQL Server 2016+)
SELECT value FROM STRING_SPLIT('Jabłko,Gruszka,Śliwka', ',');

-- STRING_AGG (SQL Server 2017+)
SELECT 
    DepartamentID,
    STRING_AGG(Nazwisko, ', ') AS Pracownicy
FROM Pracownicy
GROUP BY DepartamentID;

-- Formatowanie numeryczne w tekście
SELECT 
    FORMAT(1234567.89, 'N2') AS ZPrzecinkami,
    FORMAT(1234567.89, 'C', 'pl-PL') AS Waluta,
    STR(123.456, 10, 2) AS TekstZLiczby;
```

### 2.3 Funkcje i operatory logiczne

#### Podstawowe operatory logiczne
```sql
-- AND, OR, NOT
SELECT * FROM Produkty 
WHERE Cena > 100 AND StanMagazynowy > 0;

SELECT * FROM Zamowienia 
WHERE Status = 'Wysłane' OR Status = 'Dostarczone';

SELECT * FROM Pracownicy 
WHERE NOT (Departament = 'IT' AND Wynagrodzenie > 5000);

-- Pierwszeństwo operatorów
SELECT * FROM Produkty 
WHERE (Cena > 100 OR Promocja = 1) AND StanMagazynowy > 0;
```

#### Funkcje warunkowe
```sql
-- IIF (SQL Server 2012+)
SELECT 
    NazwaProduktu,
    Cena,
    IIF(StanMagazynowy > 0, 'Dostępny', 'Niedostępny') AS Status
FROM Produkty;

-- CHOOSE
SELECT 
    CHOOSE(MONTH(DataZamowienia), 
        'Styczeń', 'Luty', 'Marzec', 'Kwiecień', 
        'Maj', 'Czerwiec', 'Lipiec', 'Sierpień', 
        'Wrzesień', 'Październik', 'Listopad', 'Grudzień'
    ) AS MiesiacZamowienia
FROM Zamowienia;

-- COALESCE i ISNULL
SELECT 
    COALESCE(Telefon, Email, 'Brak kontaktu') AS Kontakt,
    ISNULL(Rabat, 0) AS RabatDomyslny
FROM Klienci;

-- NULLIF
SELECT 
    Cena,
    Ilosc,
    Cena / NULLIF(Ilosc, 0) AS CenaJednostkowa
FROM SzczegolyZamowienia;
```

#### Operatory EXISTS i ALL/ANY
```sql
-- EXISTS
SELECT * FROM Klienci k
WHERE EXISTS (
    SELECT 1 FROM Zamowienia z 
    WHERE z.KlientID = k.KlientID 
    AND z.DataZamowienia > DATEADD(MONTH, -1, GETDATE())
);

-- NOT EXISTS
SELECT * FROM Produkty p
WHERE NOT EXISTS (
    SELECT 1 FROM SzczegolyZamowienia sz 
    WHERE sz.ProduktID = p.ProduktID
);

-- ALL
SELECT * FROM Produkty
WHERE Cena > ALL (
    SELECT Cena FROM Produkty WHERE KategoriaID = 2
);

-- ANY/SOME
SELECT * FROM Pracownicy
WHERE Wynagrodzenie > ANY (
    SELECT Wynagrodzenie FROM Pracownicy WHERE Departament = 'IT'
);
```

---

## 3. Przykładowa baza danych

### Struktura bazy danych
Nasza przykładowa baza danych **SklepInternetowy** zawiera następujące tabele:
- **Kategorie** - kategorie produktów
- **Produkty** - lista produktów
- **Klienci** - dane klientów
- **Pracownicy** - dane pracowników
- **Zamowienia** - nagłówki zamówień
- **SzczegolyZamowienia** - pozycje zamówień
- **Dostawcy** - informacje o dostawcach

### Gdzie pobrać przykładową bazę?

1. **Northwind** - klasyczna baza przykładowa Microsoft
   - [Download Northwind](https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs)

2. **AdventureWorks** - bardziej rozbudowana baza przykładowa
   - [Download AdventureWorks](https://docs.microsoft.com/en-us/sql/samples/adventureworks-install-configure)

3. **Wide World Importers** - nowoczesna baza przykładowa
   - [Download WWI](https://github.com/Microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0)

### Instalacja przykładowej bazy
Użyj skryptu `create_database.sql` (znajduje się w katalogu projektu) do stworzenia własnej bazy danych z przykładowymi danymi.
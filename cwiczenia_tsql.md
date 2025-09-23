# Ćwiczenia T-SQL z Rozwiązaniami

## Spis treści
1. [Ćwiczenia - Warunki ograniczające](#1-ćwiczenia---warunki-ograniczające)
2. [Ćwiczenia - ORDER BY i TOP](#2-ćwiczenia---order-by-i-top)
3. [Ćwiczenia - CASE i DISTINCT](#3-ćwiczenia---case-i-distinct)
4. [Ćwiczenia - Funkcje dat](#4-ćwiczenia---funkcje-dat)
5. [Ćwiczenia - Funkcje tekstowe](#5-ćwiczenia---funkcje-tekstowe)
6. [Ćwiczenia - Funkcje logiczne](#6-ćwiczenia---funkcje-logiczne)
7. [Ćwiczenia kompleksowe](#7-ćwiczenia-kompleksowe)

---

## 1. Ćwiczenia - Warunki ograniczające

### Ćwiczenie 1.1 - LIKE
**Zadanie:**
1. Znajdź wszystkich klientów, których nazwisko kończy się na "ski"
2. Znajdź produkty, których nazwa zawiera słowo "laptop" (niezależnie od wielkości liter)
3. Znajdź klientów z emailami z domeny "gmail.com"
4. Znajdź produkty, których nazwa składa się z dokładnie 5 znaków

**Rozwiązania:**
```sql
-- 1. Nazwiska kończące się na "ski"
SELECT * FROM Klienci WHERE Nazwisko LIKE '%ski';

-- 2. Produkty zawierające "laptop"
SELECT * FROM Produkty WHERE UPPER(Nazwa) LIKE '%LAPTOP%';

-- 3. Emaile z domeny gmail.com
SELECT * FROM Klienci WHERE Email LIKE '%@gmail.com';

-- 4. Nazwy produktów 5-znakowe
SELECT * FROM Produkty WHERE Nazwa LIKE '_____';
```

### Ćwiczenie 1.2 - BETWEEN...AND
**Zadanie:**
1. Znajdź produkty w przedziale cenowym 100-500 PLN
2. Znajdź zamówienia złożone w marcu 2024
3. Znajdź klientów urodzonych między 1980 a 1990 rokiem
4. Znajdź produkty z ilością w magazynie między 10 a 50 sztuk

**Rozwiązania:**
```sql
-- 1. Produkty 100-500 PLN
SELECT * FROM Produkty WHERE Cena BETWEEN 100 AND 500;

-- 2. Zamówienia z marca 2024
SELECT * FROM Zamowienia 
WHERE DataZamowienia BETWEEN '2024-03-01' AND '2024-03-31';

-- 3. Klienci urodzeni 1980-1990
SELECT * FROM Klienci 
WHERE YEAR(DataUrodzenia) BETWEEN 1980 AND 1990;

-- 4. Produkty 10-50 sztuk w magazynie
SELECT * FROM Produkty WHERE StanMagazynowy BETWEEN 10 AND 50;
```

### Ćwiczenie 1.3 - IS NULL/NOT NULL
**Zadanie:**
1. Znajdź klientów, którzy nie podali numeru telefonu
2. Znajdź produkty bez opisu
3. Znajdź klientów z podaną datą urodzenia
4. Znajdź zamówienia bez uwag

**Rozwiązania:**
```sql
-- 1. Klienci bez telefonu
SELECT * FROM Klienci WHERE Telefon IS NULL;

-- 2. Produkty bez opisu
SELECT * FROM Produkty WHERE Opis IS NULL;

-- 3. Klienci z datą urodzenia
SELECT * FROM Klienci WHERE DataUrodzenia IS NOT NULL;

-- 4. Zamówienia bez uwag
SELECT * FROM Zamowienia WHERE Uwagi IS NULL;
```

### Ćwiczenie 1.4 - IN
**Zadanie:**
1. Znajdź produkty z kategorii o ID: 1, 3, 5
2. Znajdź klientów z miast: Warszawa, Kraków, Gdańsk
3. Znajdź zamówienia ze statusem: "W realizacji", "Wysłane"
4. Znajdź produkty z określonymi kodami: "PROD001", "PROD005", "PROD010"

**Rozwiązania:**
```sql
-- 1. Produkty z kategorii 1, 3, 5
SELECT * FROM Produkty WHERE KategoriaID IN (1, 3, 5);

-- 2. Klienci z wybranych miast
SELECT * FROM Klienci WHERE Miasto IN ('Warszawa', 'Kraków', 'Gdańsk');

-- 3. Zamówienia z określonym statusem
SELECT * FROM Zamowienia WHERE Status IN ('W realizacji', 'Wysłane');

-- 4. Produkty z określonymi kodami
SELECT * FROM Produkty WHERE KodProduktu IN ('PROD001', 'PROD005', 'PROD010');
```

---

## 2. Ćwiczenia - ORDER BY i TOP

### Ćwiczenie 2.1 - ORDER BY
**Zadanie:**
1. Wyświetl produkty posortowane według ceny rosnąco
2. Wyświetl klientów posortowanych według nazwiska malejąco
3. Wyświetl zamówienia posortowane według daty (najnowsze pierwsze), a następnie według wartości
4. Wyświetl produkty posortowane według kategorii, a w ramach kategorii według nazwy

**Rozwiązania:**
```sql
-- 1. Produkty według ceny rosnąco
SELECT * FROM Produkty ORDER BY Cena ASC;

-- 2. Klienci według nazwiska malejąco
SELECT * FROM Klienci ORDER BY Nazwisko DESC;

-- 3. Zamówienia według daty i wartości
SELECT * FROM Zamowienia ORDER BY DataZamowienia DESC, WartoscZamowienia ASC;

-- 4. Produkty według kategorii i nazwy
SELECT * FROM Produkty ORDER BY KategoriaID ASC, Nazwa ASC;
```

### Ćwiczenie 2.2 - TOP
**Zadanie:**
1. Wyświetl 5 najdroższych produktów
2. Wyświetl 10% najaktywniejszych klientów (według liczby zamówień)
3. Wyświetl 3 ostatnie zamówienia
4. Wyświetl TOP 5 produktów z największym stanem magazynowym (uwzględnij remisy)

**Rozwiązania:**
```sql
-- 1. 5 najdroższych produktów
SELECT TOP 5 * FROM Produkty ORDER BY Cena DESC;

-- 2. 10% najaktywniejszych klientów
SELECT TOP 10 PERCENT k.*, COUNT(z.ZamowienieID) as LiczbaZamowien
FROM Klienci k
LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Telefon, k.Miasto, k.DataUrodzenia
ORDER BY LiczbaZamowien DESC;

-- 3. 3 ostatnie zamówienia
SELECT TOP 3 * FROM Zamowienia ORDER BY DataZamowienia DESC;

-- 4. TOP 5 produktów z największym stanem (z remisami)
SELECT TOP 5 WITH TIES * FROM Produkty ORDER BY StanMagazynowy DESC;
```

---

## 3. Ćwiczenia - CASE i DISTINCT

### Ćwiczenie 3.1 - CASE
**Zadanie:**
1. Sklasyfikuj produkty według ceny: do 100 PLN - "Tanie", 100-500 PLN - "Średnie", powyżej 500 PLN - "Drogie"
2. Określ status zamówienia na podstawie daty: z ostatnich 30 dni - "Aktualne", starsze - "Archiwalne"
3. Oceń stan magazynowy: 0 - "Brak", 1-10 - "Niski", 11-50 - "Średni", >50 - "Wysoki"
4. Sklasyfikuj klientów według wieku: <25 - "Młodzi", 25-40 - "Dorośli", >40 - "Starsi"

**Rozwiązania:**
```sql
-- 1. Klasyfikacja produktów według ceny
SELECT 
    Nazwa, 
    Cena,
    CASE 
        WHEN Cena <= 100 THEN 'Tanie'
        WHEN Cena BETWEEN 101 AND 500 THEN 'Średnie'
        ELSE 'Drogie'
    END AS KategoriaCenowa
FROM Produkty;

-- 2. Status zamówienia według daty
SELECT 
    ZamowienieID,
    DataZamowienia,
    CASE 
        WHEN DataZamowienia >= DATEADD(day, -30, GETDATE()) THEN 'Aktualne'
        ELSE 'Archiwalne'
    END AS StatusCzasowy
FROM Zamowienia;

-- 3. Ocena stanu magazynowego
SELECT 
    Nazwa,
    StanMagazynowy,
    CASE 
        WHEN StanMagazynowy = 0 THEN 'Brak'
        WHEN StanMagazynowy BETWEEN 1 AND 10 THEN 'Niski'
        WHEN StanMagazynowy BETWEEN 11 AND 50 THEN 'Średni'
        ELSE 'Wysoki'
    END AS OcenaStanu
FROM Produkty;

-- 4. Klasyfikacja klientów według wieku
SELECT 
    Imie,
    Nazwisko,
    DataUrodzenia,
    DATEDIFF(year, DataUrodzenia, GETDATE()) AS Wiek,
    CASE 
        WHEN DATEDIFF(year, DataUrodzenia, GETDATE()) < 25 THEN 'Młodzi'
        WHEN DATEDIFF(year, DataUrodzenia, GETDATE()) BETWEEN 25 AND 40 THEN 'Dorośli'
        ELSE 'Starsi'
    END AS GrupaWiekowa
FROM Klienci
WHERE DataUrodzenia IS NOT NULL;
```

### Ćwiczenie 3.2 - DISTINCT
**Zadanie:**
1. Wyświetl unikalne miasta klientów
2. Znajdź ile jest unikalnych kategorii produktów
3. Wyświetl unikalne kombinacje miasto-województwo
4. Znajdź unikalne lata, w których składano zamówienia

**Rozwiązania:**
```sql
-- 1. Unikalne miasta klientów
SELECT DISTINCT Miasto FROM Klienci ORDER BY Miasto;

-- 2. Liczba unikalnych kategorii
SELECT COUNT(DISTINCT KategoriaID) AS LiczbaKategorii FROM Produkty;

-- 3. Unikalne kombinacje miasto-województwo
SELECT DISTINCT Miasto, Wojewodztwo FROM Klienci ORDER BY Wojewodztwo, Miasto;

-- 4. Unikalne lata zamówień
SELECT DISTINCT YEAR(DataZamowienia) AS RokZamowienia 
FROM Zamowienia 
ORDER BY RokZamowienia DESC;
```

---

## 4. Ćwiczenia - Funkcje dat

### Ćwiczenie 4.1 - Podstawowe funkcje dat
**Zadanie:**
1. Wyświetl aktualną datę i czas
2. Dla każdego klienta wyświetl wiek w pełnych latach
3. Wyświetl zamówienia z informacją o dniu tygodnia
4. Znajdź produkty dodane w tym roku

**Rozwiązania:**
```sql
-- 1. Aktualna data i czas
SELECT 
    GETDATE() AS AktualnyDateTime,
    SYSDATETIME() AS AktualnyDateTime2,
    FORMAT(GETDATE(), 'yyyy-MM-dd HH:mm:ss') AS SformatowanaData;

-- 2. Wiek klientów
SELECT 
    Imie, 
    Nazwisko, 
    DataUrodzenia,
    DATEDIFF(year, DataUrodzenia, GETDATE()) AS Wiek
FROM Klienci 
WHERE DataUrodzenia IS NOT NULL;

-- 3. Zamówienia z dniem tygodnia
SELECT 
    ZamowienieID,
    DataZamowienia,
    DATENAME(weekday, DataZamowienia) AS DzienTygodnia
FROM Zamowienia;

-- 4. Produkty dodane w tym roku
SELECT * FROM Produkty 
WHERE YEAR(DataDodania) = YEAR(GETDATE());
```

### Ćwiczenie 4.2 - Operacje na datach
**Zadanie:**
1. Znajdź zamówienia z ostatnich 30 dni
2. Wyświetl produkty, których termin ważności to najbliższe 7 dni
3. Dla każdego zamówienia wyświetl liczbę dni od złożenia
4. Znajdź klientów, którzy urodzili się w tym miesiącu

**Rozwiązania:**
```sql
-- 1. Zamówienia z ostatnich 30 dni
SELECT * FROM Zamowienia 
WHERE DataZamowienia >= DATEADD(day, -30, GETDATE());

-- 2. Produkty z terminem ważności w ciągu 7 dni
SELECT * FROM Produkty 
WHERE TerminWaznosci BETWEEN GETDATE() AND DATEADD(day, 7, GETDATE());

-- 3. Dni od złożenia zamówienia
SELECT 
    ZamowienieID,
    DataZamowienia,
    DATEDIFF(day, DataZamowienia, GETDATE()) AS DniOdZlozenia
FROM Zamowienia;

-- 4. Klienci urodzeni w tym miesiącu
SELECT * FROM Klienci 
WHERE MONTH(DataUrodzenia) = MONTH(GETDATE())
AND DataUrodzenia IS NOT NULL;
```

---

## 5. Ćwiczenia - Funkcje tekstowe

### Ćwiczenie 5.1 - Podstawowe operacje tekstowe
**Zadanie:**
1. Wyświetl imiona i nazwiska klientów wielkimi literami
2. Znajdź długość nazw produktów
3. Usuń nadmiarowe spacje z nazw produktów
4. Wyświetl pierwsze 3 znaki kodów produktów

**Rozwiązania:**
```sql
-- 1. Imiona i nazwiska wielkimi literami
SELECT 
    UPPER(Imie) AS ImieDuze,
    UPPER(Nazwisko) AS NazwiskoDuze
FROM Klienci;

-- 2. Długość nazw produktów
SELECT 
    Nazwa,
    LEN(Nazwa) AS DlugoscNazwy
FROM Produkty
ORDER BY DlugoscNazwy DESC;

-- 3. Usunięcie nadmiarowych spacji
SELECT 
    Nazwa,
    LTRIM(RTRIM(Nazwa)) AS NazwaOczyszczona
FROM Produkty;

-- 4. Pierwsze 3 znaki kodów produktów
SELECT 
    KodProduktu,
    LEFT(KodProduktu, 3) AS Prefiks
FROM Produkty;
```

### Ćwiczenie 5.2 - Zaawansowane operacje tekstowe
**Zadanie:**
1. Połącz imię i nazwisko klienta w jedno pole "Pełne Imię"
2. Zastąp wszystkie wystąpienia słowa "Laptop" na "Notebook" w nazwach produktów
3. Wyświetl emaile z wyodrębnionym imieniem użytkownika (część przed @)
4. Sprawdź które nazwy produktów zawierają cyfry

**Rozwiązania:**
```sql
-- 1. Połączenie imienia i nazwiska
SELECT 
    Imie,
    Nazwisko,
    CONCAT(Imie, ' ', Nazwisko) AS PelneImie
FROM Klienci;

-- 2. Zastąpienie "Laptop" na "Notebook"
SELECT 
    Nazwa,
    REPLACE(Nazwa, 'Laptop', 'Notebook') AS NowaNazwa
FROM Produkty;

-- 3. Wyodrębnienie nazwy użytkownika z emaila
SELECT 
    Email,
    LEFT(Email, CHARINDEX('@', Email) - 1) AS NazwaUzytkownika
FROM Klienci
WHERE Email IS NOT NULL AND CHARINDEX('@', Email) > 0;

-- 4. Nazwy produktów zawierające cyfry
SELECT 
    Nazwa,
    PATINDEX('%[0-9]%', Nazwa) AS PozycjaPierwszejCyfry
FROM Produkty
WHERE PATINDEX('%[0-9]%', Nazwa) > 0;
```

---

## 6. Ćwiczenia - Funkcje logiczne

### Ćwiczenie 6.1 - Obsługa wartości NULL
**Zadanie:**
1. Zastąp puste opisy produktów tekstem "Brak opisu"
2. Dla klientów bez telefonu wyświetl "Brak kontaktu"
3. Wyświetl pierwszą dostępną informację kontaktową (email, telefon)
4. Zastąp zerowe ceny wartością NULL

**Rozwiązania:**
```sql
-- 1. Zastąpienie pustych opisów
SELECT 
    Nazwa,
    ISNULL(Opis, 'Brak opisu') AS OpisProdukt
FROM Produkty;

-- 2. Obsługa braku telefonu
SELECT 
    Imie,
    Nazwisko,
    ISNULL(Telefon, 'Brak kontaktu') AS Kontakt
FROM Klienci;

-- 3. Pierwsza dostępna informacja kontaktowa
SELECT 
    Imie,
    Nazwisko,
    COALESCE(Email, Telefon, 'Brak kontaktu') AS InformacjaKontaktowa
FROM Klienci;

-- 4. Zamiana zerowych cen na NULL
SELECT 
    Nazwa,
    Cena,
    NULLIF(Cena, 0) AS CenaLubNull
FROM Produkty;
```

### Ćwiczenie 6.2 - Wyrażenia warunkowe
**Zadanie:**
1. Wyświetl status dostępności produktu (w magazynie/brak)
2. Określ priorytet zamówienia na podstawie wartości
3. Oceń lojalność klienta na podstawie liczby zamówień
4. Sprawdź czy produkt wymaga uzupełnienia stanu

**Rozwiązania:**
```sql
-- 1. Status dostępności produktu
SELECT 
    Nazwa,
    StanMagazynowy,
    IIF(StanMagazynowy > 0, 'Dostępny', 'Brak') AS StatusDostepnosci
FROM Produkty;

-- 2. Priorytet zamówienia
SELECT 
    ZamowienieID,
    WartoscZamowienia,
    CASE 
        WHEN WartoscZamowienia > 1000 THEN 'Wysoki'
        WHEN WartoscZamowienia > 500 THEN 'Średni'
        ELSE 'Niski'
    END AS Priorytet
FROM Zamowienia;

-- 3. Lojalność klienta (wymaga agregacji)
SELECT 
    k.Imie,
    k.Nazwisko,
    COUNT(z.ZamowienieID) AS LiczbaZamowien,
    CASE 
        WHEN COUNT(z.ZamowienieID) > 10 THEN 'VIP'
        WHEN COUNT(z.ZamowienieID) > 5 THEN 'Stały'
        WHEN COUNT(z.ZamowienieID) > 0 THEN 'Nowy'
        ELSE 'Nieaktywny'
    END AS PoziomLojalnosci
FROM Klienci k
LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
GROUP BY k.KlientID, k.Imie, k.Nazwisko;

-- 4. Ocena potrzeby uzupełnienia stanu
SELECT 
    Nazwa,
    StanMagazynowy,
    MinimalnyStanMagazynowy,
    IIF(StanMagazynowy <= MinimalnyStanMagazynowy, 'Wymaga uzupełnienia', 'OK') AS StatusUzupelnienia
FROM Produkty;
```

---

## 7. Ćwiczenia kompleksowe

### Ćwiczenie 7.1 - Raport sprzedażowy
**Zadanie:**
Stwórz kompleksowy raport zawierający:
- Nazwę produktu i kategorię
- Liczbę sprzedanych sztuk
- Przychód całkowity
- Średnią cenę sprzedaży
- Status popularności (na podstawie liczby sprzedanych sztuk)
- Procentowy udział w sprzedaży

**Rozwiązanie:**
```sql
WITH SprzedazProduktu AS (
    SELECT 
        p.ProduktID,
        p.Nazwa,
        k.NazwaKategorii,
        SUM(sp.Ilosc) AS LiczbaSprzedanych,
        SUM(sp.Ilosc * sp.CenaJednostkowa) AS PrzchodCalkowity,
        AVG(sp.CenaJednostkowa) AS SredniaCena
    FROM Produkty p
    JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
    LEFT JOIN SzczególyZamowienia sp ON p.ProduktID = sp.ProduktID
    GROUP BY p.ProduktID, p.Nazwa, k.NazwaKategorii
),
CalkowitaSprzedaz AS (
    SELECT SUM(PrzchodCalkowity) AS CalkowityPrzychod
    FROM SprzedazProduktu
)
SELECT 
    sp.Nazwa,
    sp.NazwaKategorii,
    ISNULL(sp.LiczbaSprzedanych, 0) AS LiczbaSprzedanych,
    ISNULL(sp.PrzchodCalkowity, 0) AS PrzchodCalkowity,
    ISNULL(ROUND(sp.SredniaCena, 2), 0) AS SredniaCena,
    CASE 
        WHEN sp.LiczbaSprzedanych >= 50 THEN 'Hit sprzedaży'
        WHEN sp.LiczbaSprzedanych >= 20 THEN 'Popularny'
        WHEN sp.LiczbaSprzedanych >= 5 THEN 'Średnio popularny'
        WHEN sp.LiczbaSprzedanych > 0 THEN 'Słabo sprzedający się'
        ELSE 'Brak sprzedaży'
    END AS StatusPopularnosci,
    CASE 
        WHEN cs.CalkowityPrzychod > 0 THEN 
            ROUND((sp.PrzchodCalkowity * 100.0 / cs.CalkowityPrzychod), 2)
        ELSE 0 
    END AS ProcentUdzialu
FROM SprzedazProduktu sp
CROSS JOIN CalkowitaSprzedaz cs
ORDER BY sp.PrzchodCalkowity DESC;
```

### Ćwiczenie 7.2 - Analiza klientów
**Zadanie:**
Przygotuj analizę klientów zawierającą:
- Dane podstawowe klienta
- Wiek (jeśli dostępny)
- Liczbę zamówień
- Wartość całkowitą zamówień
- Średnią wartość zamówienia
- Ostatnie zamówienie (data)
- Klasyfikację klienta
- Dni od ostatniego zamówienia

**Rozwiązanie:**
```sql
WITH AnalizaKlientow AS (
    SELECT 
        k.KlientID,
        k.Imie,
        k.Nazwisko,
        k.Email,
        k.Miasto,
        CASE 
            WHEN k.DataUrodzenia IS NOT NULL 
            THEN DATEDIFF(year, k.DataUrodzenia, GETDATE())
            ELSE NULL 
        END AS Wiek,
        COUNT(z.ZamowienieID) AS LiczbaZamowien,
        ISNULL(SUM(z.WartoscZamowienia), 0) AS WartoscCalkowita,
        ISNULL(AVG(z.WartoscZamowienia), 0) AS SredniaWartosc,
        MAX(z.DataZamowienia) AS OstatnieZamowienie
    FROM Klienci k
    LEFT JOIN Zamowienia z ON k.KlientID = z.KlientID
    GROUP BY k.KlientID, k.Imie, k.Nazwisko, k.Email, k.Miasto, k.DataUrodzenia
)
SELECT 
    Imie,
    Nazwisko,
    Email,
    Miasto,
    Wiek,
    LiczbaZamowien,
    ROUND(WartoscCalkowita, 2) AS WartoscCalkowita,
    ROUND(SredniaWartosc, 2) AS SredniaWartosc,
    OstatnieZamowienie,
    CASE 
        WHEN OstatnieZamowienie IS NOT NULL 
        THEN DATEDIFF(day, OstatnieZamowienie, GETDATE())
        ELSE NULL 
    END AS DniOdOstatniegoZamowienia,
    CASE 
        WHEN WartoscCalkowita > 5000 AND LiczbaZamowien > 10 THEN 'VIP Premium'
        WHEN WartoscCalkowita > 2000 AND LiczbaZamowien > 5 THEN 'VIP'
        WHEN WartoscCalkowita > 1000 OR LiczbaZamowien > 3 THEN 'Stały klient'
        WHEN LiczbaZamowien > 0 THEN 'Nowy klient'
        ELSE 'Nieaktywny'
    END AS KlasyfikacjaKlienta,
    CASE 
        WHEN OstatnieZamowienie IS NULL THEN 'Brak zamówień'
        WHEN DATEDIFF(day, OstatnieZamowienie, GETDATE()) <= 30 THEN 'Aktywny'
        WHEN DATEDIFF(day, OstatnieZamowienie, GETDATE()) <= 90 THEN 'Uśpiony'
        ELSE 'Nieaktywny'
    END AS StatusAktywnosci
FROM AnalizaKlientow
ORDER BY WartoscCalkowita DESC, LiczbaZamowien DESC;
```

### Ćwiczenie 7.3 - Raport magazynowy
**Zadanie:**
Stwórz raport magazynowy pokazujący:
- Produkty wymagające natychmiastowego uzupełnienia
- Produkty z nadmiarem (powyżej maksymalnego stanu)
- Wartość magazynu według kategorii
- Produkty bez ruchu (brak sprzedaży w ostatnich 90 dniach)

**Rozwiązanie:**
```sql
-- Produkty wymagające uzupełnienia
SELECT 'WYMAGA UZUPEŁNIENIA' AS Status,
       p.Nazwa,
       k.NazwaKategorii,
       p.StanMagazynowy AS AktualnyStanMagazynowy,
       p.MinimalnyStanMagazynowy,
       (p.MinimalnyStanMagazynowy - p.StanMagazynowy) AS IloscDoUzupelnienia,
       (p.MinimalnyStanMagazynowy - p.StanMagazynowy) * p.Cena AS WartoscUzupelnienia
FROM Produkty p
JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
WHERE p.StanMagazynowy <= p.MinimalnyStanMagazynowy

UNION ALL

-- Produkty z nadmiarem
SELECT 'NADMIAR' AS Status,
       p.Nazwa,
       k.NazwaKategorii,
       p.StanMagazynowy,
       p.MaxymalnyStanMagazynowy,
       (p.StanMagazynowy - p.MaxymalnyStanMagazynowy) AS NadmiarIlosci,
       (p.StanMagazynowy - p.MaxymalnyStanMagazynowy) * p.Cena AS WartoscNadmiaru
FROM Produkty p
JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
WHERE p.StanMagazynowy > p.MaxymalnyStanMagazynowy

ORDER BY Status, WartoscUzupelnienia DESC, WartoscNadmiaru DESC;

-- Wartość magazynu według kategorii
SELECT 
    k.NazwaKategorii,
    COUNT(p.ProduktID) AS LiczbaProduktow,
    SUM(p.StanMagazynowy) AS CalkowityStanMagazynowy,
    SUM(p.StanMagazynowy * p.Cena) AS WartoscMagazynu,
    AVG(p.Cena) AS SredniaCena,
    MIN(p.Cena) AS MinCena,
    MAX(p.Cena) AS MaxCena
FROM Kategorie k
LEFT JOIN Produkty p ON k.KategoriaID = p.KategoriaID
GROUP BY k.KategoriaID, k.NazwaKategorii
ORDER BY WartoscMagazynu DESC;

-- Produkty bez ruchu w ostatnich 90 dniach
SELECT 
    p.Nazwa,
    k.NazwaKategorii,
    p.StanMagazynowy,
    p.Cena,
    (p.StanMagazynowy * p.Cena) AS WartoscZamrozona,
    ISNULL(MAX(z.DataZamowienia), 'Brak sprzedaży') AS OstatniaNabycie,
    CASE 
        WHEN MAX(z.DataZamowienia) IS NULL THEN 'Nigdy nie sprzedany'
        ELSE CAST(DATEDIFF(day, MAX(z.DataZamowienia), GETDATE()) AS varchar) + ' dni temu'
    END AS OstatniaSprzedaz
FROM Produkty p
JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
LEFT JOIN SzczególyZamowienia sz ON p.ProduktID = sz.ProduktID
LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID 
    AND z.DataZamowienia >= DATEADD(day, -90, GETDATE())
GROUP BY p.ProduktID, p.Nazwa, k.NazwaKategorii, p.StanMagazynowy, p.Cena
HAVING MAX(z.DataZamowienia) IS NULL OR MAX(z.DataZamowienia) < DATEADD(day, -90, GETDATE())
ORDER BY WartoscZamrozona DESC;
```

---

## Wskazówki do rozwiązywania ćwiczeń

### 1. Planowanie zapytania
- Zawsze zacznij od zdefiniowania, jakie dane potrzebujesz
- Określ które tabele zawierają te dane
- Przemyśl kolejność operacji (WHERE → GROUP BY → HAVING → ORDER BY)

### 2. Testowanie i debugowanie
- Testuj zapytania na małych zbiorach danych
- Używaj SELECT TOP 10 podczas testowania
- Sprawdzaj wyniki krok po kroku

### 3. Optymalizacja
- Używaj indeksów na kolumnach w WHERE i JOIN
- Unikaj funkcji w WHERE na dużych tabelach
- Rozważ użycie CTE dla złożonych zapytań

### 4. Dobre praktyki
- Używaj aliasów dla tabel i kolumn
- Komentuj złożone zapytania
- Stosuj jednolitą konwencję nazewnictwa
- Zawsze obsługuj wartości NULL

### 5. Częste błędy
- Zapomnienie o NULL w porównaniach
- Błędne używanie GROUP BY z funkcjami agregującymi
- Nieprawidłowa kolejność klauzul w SELECT
- Mieszanie różnych typów danych w UNION
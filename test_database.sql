-- ========================================
-- SKRYPT TESTOWY - WERYFIKACJA POPRAWNOŚCI
-- ========================================

-- Test 1: Sprawdź czy wszystkie tabele zostały utworzone
SELECT 'Test 1: Lista tabel' as Test;
SELECT TABLE_NAME as 'Utworzone tabele'
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE' 
  AND TABLE_CATALOG = 'KursTSQL'
ORDER BY TABLE_NAME;

-- Test 2: Sprawdź liczbę rekordów w każdej tabeli
SELECT 'Test 2: Liczba rekordów' as Test;
SELECT 
    'Kategorie' AS Tabela, COUNT(*) AS Liczba FROM Kategorie
UNION ALL
SELECT 'Produkty', COUNT(*) FROM Produkty
UNION ALL
SELECT 'Klienci', COUNT(*) FROM Klienci
UNION ALL
SELECT 'Zamowienia', COUNT(*) FROM Zamowienia
UNION ALL
SELECT 'SzczegółyZamowienia', COUNT(*) FROM SzczegółyZamowienia
UNION ALL
SELECT 'Dostawcy', COUNT(*) FROM Dostawcy
UNION ALL
SELECT 'Produkty_Dostawcy', COUNT(*) FROM Produkty_Dostawcy;

-- Test 3: Sprawdź integralność więzów (foreign keys)
SELECT 'Test 3: Integralność danych' as Test;

-- Test 3a: Czy wszystkie produkty mają prawidłowe KategoriaID
SELECT 'Produkty bez kategorii' AS Opis, COUNT(*) AS Liczba
FROM Produkty p
LEFT JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
WHERE k.KategoriaID IS NULL;

-- Test 3b: Czy wszystkie zamówienia mają prawidłowe KlientID
SELECT 'Zamówienia bez klienta' AS Opis, COUNT(*) AS Liczba
FROM Zamowienia z
LEFT JOIN Klienci k ON z.KlientID = k.KlientID
WHERE k.KlientID IS NULL;

-- Test 3c: Czy wszystkie szczegóły zamówień mają prawidłowe ID
SELECT 'Szczegóły bez zamówienia' AS Opis, COUNT(*) AS Liczba
FROM SzczegółyZamowienia sz
LEFT JOIN Zamowienia z ON sz.ZamowienieID = z.ZamowienieID
WHERE z.ZamowienieID IS NULL;

SELECT 'Szczegóły bez produktu' AS Opis, COUNT(*) AS Liczba
FROM SzczegółyZamowienia sz
LEFT JOIN Produkty p ON sz.ProduktID = p.ProduktID
WHERE p.ProduktID IS NULL;

-- Test 4: Sprawdź poprawność danych biznesowych
SELECT 'Test 4: Logika biznesowa' as Test;

-- Test 4a: Czy wszystkie ceny są dodatnie
SELECT 'Produkty z ceną <= 0' AS Opis, COUNT(*) AS Liczba
FROM Produkty 
WHERE Cena <= 0;

-- Test 4b: Czy wszystkie zamówienia mają poprawną wartość
SELECT 'Zamówienia z błędną wartością' AS Opis, COUNT(*) AS Liczba
FROM Zamowienia z
WHERE z.WartoscZamowienia != (
    SELECT SUM(sz.Ilosc * sz.CenaJednostkowa * (1 - sz.Rabat/100))
    FROM SzczegółyZamowienia sz 
    WHERE sz.ZamowienieID = z.ZamowienieID
);

-- Test 5: Próbne zapytania z kursu
SELECT 'Test 5: Przykładowe zapytania' as Test;

-- Test 5a: TOP 5 najdroższych produktów
SELECT TOP 5 Nazwa, Cena FROM Produkty ORDER BY Cena DESC;

-- Test 5b: Produkty z LIKE
SELECT COUNT(*) as 'Produkty zawierające "Pro"'
FROM Produkty WHERE Nazwa LIKE '%Pro%';

-- Test 5c: Klienci z określonych miast
SELECT COUNT(*) as 'Klienci z Warszawy lub Krakowa'
FROM Klienci WHERE Miasto IN ('Warszawa', 'Kraków');

-- Test 5d: CASE - klasyfikacja produktów
SELECT 
    COUNT(CASE WHEN Cena < 500 THEN 1 END) as 'Tanie',
    COUNT(CASE WHEN Cena BETWEEN 500 AND 2000 THEN 1 END) as 'Średnie',
    COUNT(CASE WHEN Cena > 2000 THEN 1 END) as 'Drogie'
FROM Produkty;

PRINT '';
PRINT '=== TESTY ZAKOŃCZONE ===';
PRINT 'Jeśli wszystkie liczby w testach integralności wynoszą 0, baza jest poprawna!';
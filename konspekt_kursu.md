## Kurs T-SQL: Podstawy zapytań i funkcji

### Cel kursu
Uczestnik opanuje podstawy języka T-SQL w kontekście MS SQL Server: filtrowanie danych, sortowanie, ograniczanie wyników, warunkowe projekcje, eliminację duplikatów oraz kluczowe funkcje (daty/czas, tekst, logika). 

### Wymagania wstępne
- Podstawy relacyjnych baz danych (tabele, kolumny, wiersze, klucze)
- Środowisko: SQL Server (Developer/Express/Azure SQL), narzędzie klienckie (SSMS / Azure Data Studio)

### Agenda
1. Wprowadzenie do T-SQL i SELECT
   - Struktura zapytania: SELECT ... FROM ... WHERE ...
   - Aliasowanie kolumn i tabel
2. Warunki ograniczające
   - LIKE, BETWEEN ... AND, IS NULL, IN
   - Kombinacje warunków AND/OR, operator NOT
3. Sortowanie wyników
   - ORDER BY (rosnąco/malejąco, wielopolowe sortowanie)
4. Ograniczanie liczby wierszy
   - TOP (z PERCENT, WITH TIES)
5. Projekcje warunkowe
   - Instrukcja CASE (prosta i wyszukująca)
6. Eliminacja duplikatów
   - DISTINCT
7. Funkcje i operatory
   - Daty i czas (GETDATE, DATEADD, DATEDIFF, FORMAT w kliencie)
   - Tekst (LEN, LEFT/RIGHT, SUBSTRING, CHARINDEX, REPLACE, TRIM)
   - Logika (ISNULL/COALESCE, IIF)

### Materiały
- Plik z ćwiczeniami: `cwiczenia_tsql.md`
- Rozwiązania: `rozwiazania_tsql.md`
- Przykładowa baza danych: `sample_db.sql`
- Alternatywne bazy: AdventureWorks, Northwind (linki w „Instrukcje ładowania”)

### Efekty kształcenia
- Umiejętność budowy zapytań SELECT z filtrami
- Stosowanie ORDER BY, TOP, DISTINCT
- Zastosowanie CASE i funkcji daty/tekstu/logiki

### Kryteria zaliczenia
- Poprawne wykonanie min. 80% ćwiczeń oraz krótkiego quizu podsumowującego

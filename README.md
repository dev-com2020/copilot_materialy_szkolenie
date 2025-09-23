# Kurs T-SQL - Kompletne Materiały Szkoleniowe

Kompletny zestaw materiałów do nauki języka T-SQL (Microsoft SQL Server) zawierający teorię, ćwiczenia z rozwiązaniami oraz gotową bazę danych przykładową.

## 📋 Zawartość kursu

| Plik | Opis |
|------|------|
| `kurs_tsql_materialy.md` | **Główne materiały szkoleniowe** - teoria i przykłady |
| `cwiczenia_tsql.md` | **Ćwiczenia praktyczne** z kompletnymi rozwiązaniami |
| `create_database.sql` | Skrypt tworzący strukturę bazy danych |
| `insert_sample_data.sql` | Skrypt z przykładowymi danymi |
| `test_database.sql` | Skrypt testowy weryfikujący poprawność instalacji |
| `database_setup_instructions.md` | **Instrukcje instalacji** i konfiguracji |

## 🎯 Tematyka kursu

### 1. Język T-SQL - Podstawowe konstrukcje
- **LIKE** - wyszukiwanie wzorców z wildcards (`%`, `_`, `[]`)
- **BETWEEN...AND** - sprawdzanie zakresów wartości
- **IS NULL/NOT NULL** - obsługa wartości pustych
- **IN** - sprawdzanie przynależności do listy wartości
- **ORDER BY** - sortowanie wyników (ASC/DESC, wiele kolumn)
- **TOP** - ograniczanie liczby wyników (z/bez PERCENT, WITH TIES)
- **CASE** - wyrażenia warunkowe (forma prosta i wyszukująca)
- **DISTINCT** - eliminowanie duplikatów

### 2. Funkcje i operatory w T-SQL
- **Funkcje dat** - GETDATE(), DATEADD(), DATEDIFF(), FORMAT()
- **Funkcje tekstowe** - LEN(), UPPER(), LOWER(), SUBSTRING(), REPLACE()
- **Funkcje logiczne** - ISNULL(), COALESCE(), NULLIF(), IIF()

## 🗃️ Struktura bazy danych

Przykładowa baza danych **KursTSQL** zawiera:

```
Kategorie (7 rekordów)
├── Produkty (28 rekordów)
    ├── SzczegółyZamowienia (30 rekordów)
    └── Produkty_Dostawcy
│
Klienci (15 rekordów)
├── Zamowienia (25 rekordów)
│
Dostawcy (5 rekordów)
```

### Przykładowe kategorie produktów:
- 💻 Laptopy (Dell, Apple, HP, Lenovo, ASUS)
- 📱 Smartfony (iPhone, Samsung, Google, OnePlus, Xiaomi)
- 📋 Tablety (iPad, Galaxy Tab, Surface)
- 🖱️ Akcesoria (myszy, klawiatury, słuchawki, powerbanki)
- 🎮 Gaming (konsole PlayStation/Xbox, pady, monitory)
- 🎵 Audio/Video (słuchawki, głośniki, kamery)
- 💾 Oprogramowanie (Office, antywirus, Adobe)

## 🚀 Szybki start

### 1. Instalacja (5-10 minut)
```bash
# 1. Pobierz SQL Server Express
# 2. Zainstaluj SQL Server Management Studio (SSMS)
# 3. Połącz się z serwerem
```

### 2. Utworzenie bazy (2 minuty)
```sql
-- W SSMS wykonaj kolejno:
1. create_database.sql     -- tworzy strukturę
2. insert_sample_data.sql  -- wstawia przykładowe dane
```

### 3. Weryfikacja instalacji
```sql
USE KursTSQL;
SELECT COUNT(*) AS LiczbaProduktow FROM Produkty;  -- powinno zwrócić 28
```

**Jeśli wystąpią błędy**: Uruchom plik `test_database.sql` aby zdiagnozować problem lub sprawdź sekcję "Rozwiązywanie problemów" w `database_setup_instructions.md`.

### 4. Rozpoczęcie nauki
Otwórz `kurs_tsql_materialy.md` i zacznij od rozdziału 1.

## 📊 Przykładowe zapytania

```sql
-- TOP 5 najdroższych produktów
SELECT TOP 5 Nazwa, Cena 
FROM Produkty 
ORDER BY Cena DESC;

-- Klienci z Warszawy i Krakowa
SELECT Imie, Nazwisko, Miasto 
FROM Klienci 
WHERE Miasto IN ('Warszawa', 'Kraków');

-- Produkty z rabatem cenowym
SELECT Nazwa, Cena,
    CASE 
        WHEN Cena < 500 THEN 'Promocja -20%'
        WHEN Cena < 1000 THEN 'Promocja -10%'
        ELSE 'Regularna cena'
    END AS StatusPromocji
FROM Produkty;
```

## 🎯 Poziomy zaawansowania

### 🟢 Poziom podstawowy (1-3 rozdziały)
- Podstawowe SELECT z WHERE
- Sortowanie i ograniczanie wyników
- Operatory porównania i logiczne

### 🟡 Poziom średni (4-5 rozdziały)
- Funkcje dat i tekstu
- Wyrażenia warunkowe CASE
- Łączenie tabel (JOIN)

### 🔴 Poziom zaawansowany (ćwiczenia kompleksowe)
- Podzapytania i CTE
- Funkcje okna
- Procedury składowane

## 💡 Wskazówki dla instruktorów

### Proponowany plan zajęć (16 godzin akademickich):

**Zajęcia 1-2 (4h)**: Instalacja + podstawowe SELECT
- Instalacja środowiska
- Podstawowa składnia SELECT
- WHERE z operatorami LIKE, BETWEEN, IN, IS NULL

**Zajęcia 3-4 (4h)**: Sortowanie i grupowanie
- ORDER BY w różnych wariantach  
- TOP z opcjami
- Wprowadzenie do DISTINCT

**Zajęcia 5-6 (4h)**: CASE i funkcje
- Wyrażenia warunkowe CASE
- Podstawowe funkcje tekstowe
- Funkcje dat i czasu

**Zajęcia 7-8 (4h)**: Ćwiczenia praktyczne
- Rozwiązywanie ćwiczeń z pliku
- Projekty grupowe
- Analiza danych biznesowych

### Dodatkowe materiały dla chętnych:
- Funkcje okna (OVER, PARTITION BY)
- CTEs (Common Table Expressions) 
- Procedury składowane
- Triggery

## 🌐 Alternatywne środowiska

Jeśli nie możesz zainstalować SQL Server lokalnie:

### Online IDE:
- **DB Fiddle** - db-fiddle.com (obsługuje SQL Server)
- **SQLite Online** - sqliteonline.com (podobna składnia)
- **W3Schools SQL Tryit** - w3schools.com/sql/trysql.asp

### Chmurowe:
- **Azure SQL Database** (darmowe konto Azure)
- **AWS RDS SQL Server** (Free Tier)

### Konteneryzowane:
```bash
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=MyPass123!" \
   -p 1433:1433 --name sqlserver \
   -d mcr.microsoft.com/mssql/server:2022-latest
```

## 📚 Dodatkowe zasoby

- **Microsoft Learn**: Oficjalne kursy T-SQL
- **SQL Server Documentation**: Kompletna dokumentacja
- **Stack Overflow**: Społeczność programistów SQL
- **SQLServerCentral**: Artykuły i tutoriale
- **Red Gate SQL Prompt**: Narzędzie pomocnicze (trial)

## ❓ FAQ

**P: Czy potrzebuję znajomości SQL aby rozpocząć kurs?**
O: Nie, kurs rozpoczyna się od podstaw.

**P: Ile czasu zajmuje przejście całego kursu?**
O: 15-20 godzin samodzielnej nauki + ćwiczenia.

**P: Czy materiały są aktualne?**
O: Tak, oparte na SQL Server 2019/2022.

**P: Co po ukończeniu kursu?**
O: Polecamy kurs zaawansowany z JOINami, procedurami składowanymi i optymalizacją.

---

**Autor**: Materiały kursu T-SQL  
**Wersja**: 1.0  
**Data**: 2024  
**Licencja**: Materiały edukacyjne - wolne użycie
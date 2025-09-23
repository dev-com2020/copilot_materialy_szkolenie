# Instrukcje Instalacji i Konfiguracji Bazy Danych - Kurs T-SQL

## Spis treści
1. [Wymagania systemowe](#1-wymagania-systemowe)
2. [Instalacja Microsoft SQL Server](#2-instalacja-microsoft-sql-server)
3. [Instalacja SQL Server Management Studio (SSMS)](#3-instalacja-sql-server-management-studio-ssms)
4. [Utworzenie bazy danych](#4-utworzenie-bazy-danych)
5. [Załadowanie przykładowych danych](#5-załadowanie-przykładowych-danych)
6. [Weryfikacja instalacji](#6-weryfikacja-instalacji)
7. [Alternatywne opcje](#7-alternatywne-opcje)
8. [Rozwiązywanie problemów](#8-rozwiązywanie-problemów)

---

## 1. Wymagania systemowe

### Minimalne wymagania dla SQL Server Express:
- **System operacyjny**: Windows 10/11, Windows Server 2016 lub nowszy
- **Pamięć RAM**: 1 GB (zalecane 4 GB)
- **Procesor**: x64 1.4 GHz (zalecane 2.0 GHz)
- **Miejsce na dysku**: 6 GB wolnego miejsca
- **Rozdzielczość**: 1024×768 lub wyższa

### Dla systemów Linux/macOS:
- **Docker** (zalecane)
- **Azure Data Studio** jako narzędzie do zarządzania

---

## 2. Instalacja Microsoft SQL Server

### Opcja A: SQL Server Express (Windows) - ZALECANA DLA KURSU

1. **Pobierz SQL Server Express:**
   - Przejdź na: https://www.microsoft.com/sql-server/sql-server-downloads
   - Kliknij "Download now" w sekcji Express
   - Pobierz plik `SQL2022-SSEI-Expr.exe`

2. **Uruchom instalator:**
   ```
   SQL2022-SSEI-Expr.exe
   ```

3. **Wybierz typ instalacji:**
   - Wybierz "Custom" dla pełnej kontroli
   - Lub "Basic" dla szybkiej instalacji z domyślnymi ustawieniami

4. **Konfiguracja instalacji (jeśli wybrano Custom):**
   - **Instancja**: Domyślna (SQLEXPRESS) lub nazwana
   - **Uwierzytelnianie**: Mixed Mode (SQL Server i Windows Authentication)
   - **Hasło SA**: Ustaw silne hasło dla administratora
   - **Katalogi danych**: Pozostaw domyślne ścieżki

5. **Zakończ instalację** i zanotuj:
   - Nazwę serwera (zwykle: `localhost\SQLEXPRESS` lub `.\SQLEXPRESS`)
   - Hasło użytkownika `sa`

### Opcja B: SQL Server w Docker (Linux/macOS)

```bash
# Pobierz i uruchom SQL Server w kontenerze
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=TwojeHasło123!" \
   -p 1433:1433 --name sqlserver \
   -d mcr.microsoft.com/mssql/server:2022-latest

# Sprawdź czy kontener działa
docker ps
```

---

## 3. Instalacja SQL Server Management Studio (SSMS)

### Windows:

1. **Pobierz SSMS:**
   - Przejdź na: https://docs.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms
   - Pobierz najnowszą wersję SSMS

2. **Zainstaluj SSMS:**
   - Uruchom pobrany plik `SSMS-Setup-ENU.exe`
   - Postępuj zgodnie z instrukcjami instalatora
   - Restart komputera może być wymagany

3. **Uruchom SSMS** i połącz się z serwerem:
   - **Server name**: `localhost\SQLEXPRESS` (lub nazwa Twojej instancji)
   - **Authentication**: SQL Server Authentication
   - **Login**: `sa`
   - **Password**: hasło ustawione podczas instalacji

### Linux/macOS - Azure Data Studio:

1. **Pobierz Azure Data Studio:**
   - Przejdź na: https://docs.microsoft.com/sql/azure-data-studio/download-azure-data-studio
   - Wybierz wersję dla swojego systemu operacyjnego

2. **Zainstaluj i uruchom**

3. **Połącz się z serwerem Docker:**
   - **Server**: `localhost`
   - **Authentication type**: SQL Login
   - **User name**: `sa`
   - **Password**: hasło z polecenia Docker

---

## 4. Utworzenie bazy danych

### Metoda 1: Przy użyciu SSMS

1. **Otwórz SSMS** i połącz się z serwerem
2. **Otwórz nowe zapytanie** (Ctrl+N)
3. **Skopiuj i wklej** całą zawartość pliku `create_database.sql`
4. **Wykonaj zapytanie** (F5 lub Ctrl+E)
5. **Sprawdź wyniki** w oknie Messages

### Metoda 2: Przy użyciu wiersza poleceń

```cmd
# Windows
sqlcmd -S localhost\SQLEXPRESS -U sa -P TwojeHasło -i create_database.sql

# Linux/macOS (Docker)
docker exec -it sqlserver /opt/mssql-tools/bin/sqlcmd \
   -S localhost -U sa -P TwojeHasło123! -i create_database.sql
```

### Metoda 3: Przy użyciu PowerShell

```powershell
# Zainstaluj moduł SqlServer (jeśli nie ma)
Install-Module -Name SqlServer -Force

# Wykonaj skrypt
Invoke-Sqlcmd -ServerInstance "localhost\SQLEXPRESS" -Username "sa" -Password "TwojeHasło" -InputFile "create_database.sql"
```

---

## 5. Załadowanie przykładowych danych

### Po utworzeniu struktury bazy danych:

1. **W SSMS** otwórz nowe zapytanie
2. **Upewnij się, że jesteś połączony** z bazą `KursTSQL`
3. **Skopiuj i wklej** zawartość pliku `insert_sample_data.sql`
4. **Wykonaj zapytanie** (F5)
5. **Sprawdź komunikaty** w oknie Messages - powinny pokazać statystyki załadowanych danych

⚠️ **WAŻNE**: Jeśli wystąpi błąd podczas pierwszego uruchomienia, ponów próbę. Skrypty są napisane tak, aby można było je uruchamiać wielokrotnie.

### Alternatywnie przez wiersz poleceń:

```cmd
sqlcmd -S localhost\SQLEXPRESS -U sa -P TwojeHasło -d KursTSQL -i insert_sample_data.sql
```

---

## 6. Weryfikacja instalacji

### Sprawdź czy wszystko działa poprawnie:

#### Opcja A: Podstawowa weryfikacja
```sql
-- Sprawdź czy baza została utworzona
SELECT name FROM sys.databases WHERE name = 'KursTSQL';

-- Przełącz na bazę KursTSQL
USE KursTSQL;

-- Sprawdź liczbę rekordów w tabelach
SELECT 
    'Kategorie' AS Tabela, COUNT(*) AS LiczbaRekordow FROM Kategorie
UNION ALL
SELECT 'Produkty', COUNT(*) FROM Produkty
UNION ALL
SELECT 'Klienci', COUNT(*) FROM Klienci
UNION ALL
SELECT 'Zamowienia', COUNT(*) FROM Zamowienia
UNION ALL
SELECT 'SzczegółyZamowienia', COUNT(*) FROM SzczegółyZamowienia;

-- Test podstawowego zapytania
SELECT TOP 5 
    p.Nazwa, 
    k.NazwaKategorii, 
    p.Cena 
FROM Produkty p
LEFT JOIN Kategorie k ON p.KategoriaID = k.KategoriaID
ORDER BY p.Cena DESC;
```

#### Opcja B: Kompletna weryfikacja (zalecana)
Uruchom plik `test_database.sql` - zawiera kompleksowe testy integralności danych i przykładowe zapytania z kursu.

**Oczekiwane wyniki:**
- Kategorie: 7 rekordów
- Produkty: 28 rekordów
- Klienci: 15 rekordów
- Zamówienia: 25 rekordów
- SzczegółyZamowienia: 30 rekordów

---

## 7. Alternatywne opcje

### A. Online SQL Server (Azure SQL Database)

1. **Załóż darmowe konto Azure:**
   - Przejdź na: https://azure.microsoft.com/free/
   - Otrzymasz $200 kredytu na 30 dni

2. **Utwórz Azure SQL Database:**
   - Wybierz najmniejszą konfigurację (Basic tier)
   - Skonfiguruj firewall dla swojego IP

3. **Połącz się przez SSMS** używając connection string z portalu Azure

### B. SQL Server w chmurze (zawsze dostępny)

**DB Fiddle (db-fiddle.com):**
- Wsparcie dla SQL Server
- Nie wymaga rejestracji
- Ograniczone możliwości

**SQLiteOnline.com:**
- Choć to SQLite, składnia jest podobna
- Większość ćwiczeń będzie działać

### C. Lokalna instalacja z przykładowymi bazami Microsoft

**Przykładowe bazy danych Microsoft:**
1. **AdventureWorks** (kompleksna baza e-commerce)
   ```
   https://docs.microsoft.com/en-us/sql/samples/adventureworks-install-configure
   ```

2. **Northwind** (klasyczna baza szkoleniowa)
   ```
   https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs
   ```

3. **WideWorldImporters** (nowoczesna baza demonstracyjna)
   ```
   https://docs.microsoft.com/en-us/sql/samples/wide-world-importers-what-is
   ```

---

## 8. Rozwiązywanie problemów

### Problem: Nie można połączyć się z serwerem

**Rozwiązanie:**
```sql
-- Sprawdź czy SQL Server działa
-- W Windows Services, poszukaj "SQL Server (SQLEXPRESS)"

-- Sprawdź konfigurację sieci
-- SQL Server Configuration Manager > SQL Server Network Configuration
-- Włącz TCP/IP protocol
```

**Alternatywne connection stringi:**
```
localhost\SQLEXPRESS
.\SQLEXPRESS
(local)\SQLEXPRESS
127.0.0.1\SQLEXPRESS
nazwa_komputera\SQLEXPRESS
```

### Problem: "Login failed for user 'sa'"

**Rozwiązanie:**
1. Sprawdź czy Mixed Mode Authentication jest włączone
2. Zresetuj hasło użytkownika sa:
```sql
-- Połącz się jako Windows Authentication, następnie:
ALTER LOGIN sa WITH PASSWORD = 'NoweHasło123!';
ALTER LOGIN sa ENABLE;
```

### Problem: Błąd podczas wykonywania skryptów

**Sprawdź:**
1. Czy jesteś połączony z właściwą bazą danych
2. Czy masz uprawnienia do tworzenia tabel
3. Czy wszystkie pliki są w kodowaniu UTF-8
4. Czy kopiujesz pełny skrypt (nie tylko fragmenty)

### Problem: Brak niektórych funkcji

**SQL Server Express ograniczenia:**
- Maksymalnie 10 GB na bazę danych
- Wykorzystanie tylko 1 procesora
- Maksymalnie 1410 MB RAM

**Dla kursu te ograniczenia nie są problemem.**

### Problem: Błędy związane z datami

**Ustaw format daty:**
```sql
SET DATEFORMAT ymd;
SET LANGUAGE English;
```

---

## 9. Następne kroki

Po pomyślnej instalacji możesz:

1. **Rozpocząć ćwiczenia** z pliku `cwiczenia_tsql.md`
2. **Przestudiować materiały** z pliku `kurs_tsql_materialy.md`
3. **Eksplorować strukturę bazy** używając Object Explorer w SSMS
4. **Tworzyć własne zapytania** i eksperymenty

### Przydatne zapytania do eksploracji:

```sql
-- Lista wszystkich tabel
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Struktura konkretnej tabeli
SELECT 
    COLUMN_NAME, 
    DATA_TYPE, 
    IS_NULLABLE, 
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'Produkty'
ORDER BY ORDINAL_POSITION;

-- Relacje między tabelami
SELECT 
    fk.name AS FK_Name,
    tp.name AS Parent_Table,
    cp.name AS Parent_Column,
    tr.name AS Referenced_Table,
    cr.name AS Referenced_Column
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.tables tp ON fkc.parent_object_id = tp.object_id
INNER JOIN sys.columns cp ON fkc.parent_object_id = cp.object_id AND fkc.parent_column_id = cp.column_id
INNER JOIN sys.tables tr ON fkc.referenced_object_id = tr.object_id
INNER JOIN sys.columns cr ON fkc.referenced_object_id = cr.object_id AND fkc.referenced_column_id = cr.column_id;
```

---

## Kontakt i wsparcie

W przypadku problemów z instalacją lub konfiguracją:

1. **Sprawdź dokumentację Microsoft SQL Server**
2. **Poszukaj rozwiązań na Stack Overflow**
3. **Skorzystaj z forów społeczności SQL Server**
4. **Rozważ użycie alternatywnych opcji online**

**Powodzenia w nauce T-SQL!**
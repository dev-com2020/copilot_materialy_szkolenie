# Kurs T-SQL - Kompletne materiały szkoleniowe

## 📚 Zawartość kursu

Ten kurs zawiera kompletne materiały do nauki języka T-SQL (Transact-SQL) dla Microsoft SQL Server:

1. **kurs-t-sql.md** - Główny plik z teorią i przykładami
2. **cwiczenia-t-sql.md** - Zestaw ćwiczeń praktycznych (ponad 50 zadań)
3. **rozwiazania-cwiczen.md** - Rozwiązania części 1 (rozdziały 1-3)
4. **rozwiazania-cwiczen-czesc2.md** - Rozwiązania części 2 (rozdziały 4-5)
5. **rozwiazania-cwiczen-czesc3.md** - Rozwiązania części 3 (rozdział 6 i projekt)
6. **create_database.sql** - Skrypt tworzący przykładową bazę danych
7. **README.md** - Ten plik z instrukcjami

## 🎯 Zakres tematyczny

### Część 1: Język T-SQL
- Warunki ograniczające (LIKE, BETWEEN, IS NULL, IN)
- Klauzula ORDER BY - sortowanie danych
- Klauzula TOP - ograniczanie wyników
- Instrukcja CASE w zapytaniach
- Modyfikator DISTINCT

### Część 2: Funkcje i operatory
- Funkcje daty i czasu
- Funkcje tekstowe
- Funkcje i operatory logiczne

## 🚀 Jak zacząć?

### 1. Wymagania systemowe

- **Microsoft SQL Server** 2016 lub nowszy (zalecany 2019/2022)
- **SQL Server Management Studio (SSMS)** - darmowe narzędzie do zarządzania bazą
- Minimum 4GB RAM (zalecane 8GB)
- 10GB wolnego miejsca na dysku

### 2. Instalacja SQL Server

#### Opcja A: SQL Server Developer Edition (darmowy, pełne funkcje)
1. Pobierz z: https://www.microsoft.com/sql-server/sql-server-downloads
2. Wybierz "Developer Edition"
3. Podczas instalacji wybierz:
   - "Basic" installation
   - Mixed Mode Authentication
   - Zapamiętaj hasło dla użytkownika 'sa'

#### Opcja B: SQL Server Express (darmowy, ograniczenia)
1. Pobierz z: https://www.microsoft.com/sql-server/sql-server-downloads
2. Wybierz "Express Edition"
3. Ograniczenia: max 10GB na bazę, 1GB RAM, 1 CPU

#### Opcja C: Docker (dla zaawansowanych)
```bash
docker run -e "ACCEPT_EULA=Y" -e "SA_PASSWORD=YourStrong@Passw0rd" \
  -p 1433:1433 --name sql_server_2022 \
  -d mcr.microsoft.com/mssql/server:2022-latest
```

### 3. Instalacja SQL Server Management Studio (SSMS)

1. Pobierz SSMS z: https://docs.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms
2. Zainstaluj używając domyślnych opcji
3. Po instalacji uruchom SSMS

### 4. Połączenie z serwerem

1. Otwórz SSMS
2. W oknie połączenia wpisz:
   - **Server name**: `localhost` lub `.\SQLEXPRESS` (dla Express)
   - **Authentication**: SQL Server Authentication
   - **Login**: sa
   - **Password**: hasło ustawione podczas instalacji

### 5. Utworzenie bazy danych przykładowej

1. W SSMS otwórz plik `create_database.sql`
2. Kliknij "Execute" (F5)
3. Skrypt utworzy bazę `SklepInternetowy` z przykładowymi danymi

## 📖 Jak korzystać z kursu?

### Dla początkujących:
1. Zacznij od pliku `kurs-t-sql.md`
2. Czytaj teorię i wykonuj przykłady w SSMS
3. Po każdym rozdziale przejdź do odpowiednich ćwiczeń w `cwiczenia-t-sql.md`
4. Sprawdź swoje rozwiązania w plikach `rozwiazania-cwiczen*.md`

### Dla średniozaawansowanych:
1. Przejrzyj teorię w `kurs-t-sql.md`
2. Skup się na trudniejszych ćwiczeniach (⭐⭐ i ⭐⭐⭐)
3. Wykonaj projekt końcowy z rozdziału 7

### Dla zaawansowanych:
1. Przejdź od razu do ćwiczeń
2. Wykonaj dodatkowe wyzwania na końcu pliku ćwiczeń
3. Zoptymalizuj zapytania używając planów wykonania

## 🛠️ Alternatywne środowiska

### Azure Data Studio
- Nowoczesna, wieloplatformowa alternatywa dla SSMS
- Pobierz z: https://docs.microsoft.com/sql/azure-data-studio/

### Visual Studio Code + mssql extension
- Lekkie środowisko dla prostych zapytań
- Zainstaluj rozszerzenie "mssql"

### Online:
- **SQL Fiddle**: http://sqlfiddle.com (wybierz MS SQL Server)
- **db<>fiddle**: https://dbfiddle.uk (wybierz SQL Server)

## 📊 Przykładowe bazy danych

Oprócz naszej bazy `SklepInternetowy`, możesz poćwiczyć na:

1. **Northwind** (klasyczna)
   - Mniejsza, prostsza struktura
   - https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs

2. **AdventureWorks** (zaawansowana)
   - Większa, bardziej realistyczna
   - https://docs.microsoft.com/sql/samples/adventureworks-install-configure

3. **Wide World Importers** (nowoczesna)
   - Najnowsza, z zaawansowanymi funkcjami
   - https://github.com/Microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0

## 🔧 Rozwiązywanie problemów

### Problem: Nie mogę połączyć się z serwerem
- Sprawdź czy usługa SQL Server jest uruchomiona
- W Windows: Services.msc → SQL Server (MSSQLSERVER)
- Sprawdź firewall (port 1433)

### Problem: Błąd "Login failed for user 'sa'"
- Sprawdź czy Mixed Mode Authentication jest włączone
- Zresetuj hasło sa w trybie single-user

### Problem: Brak uprawnień do utworzenia bazy
- Zaloguj się jako administrator Windows
- Użyj Windows Authentication

## 📚 Dodatkowe zasoby

### Dokumentacja oficjalna:
- [T-SQL Reference](https://docs.microsoft.com/sql/t-sql/language-reference)
- [SQL Server Tutorial](https://docs.microsoft.com/sql/sql-server/tutorials-for-sql-server-2016)

### Kursy online:
- [Microsoft Learn - T-SQL](https://docs.microsoft.com/learn/paths/get-started-querying-with-transact-sql/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)

### Książki:
- "T-SQL Fundamentals" - Itzik Ben-Gan
- "SQL Server 2019 Administration Inside Out" - Microsoft

## 💡 Wskazówki

1. **Wykonuj zapytania stopniowo** - nie próbuj od razu skomplikowanych zapytań
2. **Używaj komentarzy** - dokumentuj swój kod
3. **Testuj na małych zbiorach** - użyj TOP podczas testowania
4. **Analizuj plany wykonania** - naucz się optymalizować
5. **Rób kopie zapasowe** - przed eksperymentami z UPDATE/DELETE

## 📧 Pytania i uwagi

Ten kurs został przygotowany jako kompletny materiał do samodzielnej nauki. W razie pytań:
- Sprawdź dokumentację Microsoft
- Szukaj na Stack Overflow
- Dołącz do społeczności SQL Server

## 🎓 Certyfikaty

Po opanowaniu materiału rozważ zdobycie certyfikatu:
- Microsoft Certified: Azure Data Fundamentals
- Microsoft Certified: Azure Database Administrator Associate

---

**Powodzenia w nauce T-SQL! 🚀**
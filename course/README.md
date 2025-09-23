## Kurs T‑SQL: filtrowanie, sortowanie i funkcje

Ten kurs powstał na podstawie pliku `dane.md`. Obejmuje praktyczne wprowadzenie do filtrowania danych, sortowania, ograniczania wyników oraz korzystania z instrukcji warunkowych i funkcji T‑SQL w Microsoft SQL Server.

## Program
- Język T‑SQL
  - Warunki ograniczające: LIKE, BETWEEN … AND, IS NULL, IN
  - Sortowanie wyników: ORDER BY (MS SQL)
  - Ograniczanie liczby wierszy: TOP (MS SQL)
  - Instrukcja warunkowa: CASE
  - Eliminacja duplikatów: DISTINCT
- Funkcje i operatory w T‑SQL
  - Funkcje daty i czasu
  - Funkcje i operatory tekstowe
  - Operatory i funkcje logiczne

## Struktura repozytorium
- `modules/` – materiały wykładowe (slajdy/notatki w Markdown)
- `exercises/` – zadania do wykonania
- `solutions/` – rozwiązania do zadań
- `sql/` – przykładowa baza: schema i dane (`sample_schema.sql`, `sample_seed.sql`)
- `resources/` – dodatkowe materiały i linki

## Wymagania
- Microsoft SQL Server (np. Developer Edition lub kontener Docker)
- Klient do wykonywania zapytań (SSMS, Azure Data Studio lub `sqlcmd`)

## Szybki start (SQL Server w Docker)
1) Uruchom kontener:

```bash
docker pull mcr.microsoft.com/mssql/server:2022-latest
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=YourStrong!Passw0rd" \
  -p 1433:1433 -d --name mssql \
  mcr.microsoft.com/mssql/server:2022-latest
```

2) Skopiuj pliki SQL do kontenera i załaduj schemat oraz dane:

```bash
docker cp /workspace/course/sql/sample_schema.sql mssql:/tmp/sample_schema.sql
docker cp /workspace/course/sql/sample_seed.sql   mssql:/tmp/sample_seed.sql
docker exec -it mssql /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "YourStrong!Passw0rd" -i /tmp/sample_schema.sql
docker exec -it mssql /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "YourStrong!Passw0rd" -i /tmp/sample_seed.sql
```

3) Po załadowaniu danych łącz się do bazy `KursSQL` i wykonuj zapytania z modułów oraz ćwiczeń.

## Alternatywne ładowanie: MySQL i PostgreSQL
Skrypty są przygotowane pod T‑SQL (SQL Server). Poniżej warianty, jeśli chcesz pracować na innym silniku. Wymaga lekkich zmian składni (np. brak `TOP`, inna funkcja daty, typy znakowe):

### PostgreSQL (Docker)
```bash
docker run --name pg -e POSTGRES_PASSWORD=pass -p 5432:5432 -d postgres:16
```
- Konwersja: zamień `NVARCHAR` na `TEXT/VARCHAR`, usuń `GO`, `IDENTITY` zastąp `GENERATED ALWAYS AS IDENTITY`, funkcje `GETDATE()` → `CURRENT_DATE` lub `NOW()`, `IIF` → `CASE`.

### MySQL (Docker)
```bash
docker run --name mysql -e MYSQL_ROOT_PASSWORD=pass -p 3306:3306 -d mysql:8
```
- Konwersja: `NVARCHAR` → `VARCHAR`, `DECIMAL(12,2)` zostaje, `IDENTITY` → `AUTO_INCREMENT`, usuń `GO`, funkcje daty (`CURRENT_DATE()`), brak `TOP` – użyj `LIMIT`.

## Przykładowe bazy danych (alternatywy)
Jeśli wolisz użyć gotowych zestawów danych, polecamy:
- [AdventureWorks (Microsoft)](https://learn.microsoft.com/sql/samples/adventureworks-install-configure)
- [WideWorldImporters (Microsoft)](https://learn.microsoft.com/sql/samples/wide-world-importers-oltp-install-configure)
- [Northwind (Microsoft / społeczność)](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs)

Instrukcje instalacji znajdują się w `resources/RESOURCES.md` wraz z odnośnikami do dokumentacji T‑SQL.

## Uwaga o kompatybilności
Skrypty w `sql/` są przygotowane pod Microsoft SQL Server (T‑SQL). Część zapytań może wymagać dostosowania, jeśli chcesz uruchamiać je w innych silnikach (MySQL/PostgreSQL/SQLite).


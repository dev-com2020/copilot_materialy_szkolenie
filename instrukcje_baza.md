## Instrukcje: ładowanie bazy i alternatywne źródła

### Wymagania
- MS SQL Server (Developer/Express) lokalnie lub Azure SQL Database
- Klient: SQL Server Management Studio (SSMS) lub Azure Data Studio

### Ładowanie przykładowej bazy `SampleStore`
1. Otwórz `sample_db.sql` w SSMS/Azure Data Studio.
2. Uruchom skrypt (F5). Skrypt:
   - utworzy bazę `SampleStore` (jeśli nie istnieje),
   - zbuduje tabele `Customers`, `Products`, `Orders`, `OrderItems`,
   - wstawi dane przykładowe i utworzy widok `v_OrderValue`.
3. Zweryfikuj liczności tabel (na końcu skryptu są SELECT-y sanity check).

### Połączenie do Azure SQL (opcjonalnie)
- Utwórz zasób Azure SQL Database i pobierz parametry połączenia.
- W kliencie ustaw: Server, Database, Authentication (SQL/Entra), Username/Password.
- Uruchom `sample_db.sql` po połączeniu do wybranej bazy.

### Alternatywne bazy do nauki
- AdventureWorks (oficjalne sample Microsoft): `https://aka.ms/AdventureWorks` (script/dacpac/backup)
- Northwind (zmodernizowane skrypty): `https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs`
- WideWorldImporters: `https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/wide-world-importers`

### Uwaga dot. kompatybilności
- Skrypt używa funkcji T-SQL właściwych dla SQL Server. W Azure SQL działa bez zmian.
- Jeśli korzystasz z LocalDB/Express, upewnij się, że masz uprawnienia do tworzenia baz.

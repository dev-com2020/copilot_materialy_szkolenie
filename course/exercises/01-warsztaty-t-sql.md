## Warsztaty T‑SQL – zestaw zadań

Wykorzystaj bazę `KursSQL`. Jeśli jej nie masz, załaduj `sql/sample_schema.sql` i `sql/sample_seed.sql` zgodnie z instrukcją w `README.md`.

### Zadanie 1: Filtrowanie nazw produktów
Wypisz `ProduktId`, `Nazwa` dla produktów, których nazwa zaczyna się na literę „S”. Posortuj rosnąco po `Nazwa`.

### Zadanie 2: Zakres dat zamówień
Pokaż zamówienia z 2024 roku (użyj `BETWEEN`). Zwróć `ZamowienieId`, `DataZamowienia`.

### Zadanie 3: Wartości puste
Znajdź klientów bez numeru telefonu (`Telefon IS NULL`). Zwróć `KlientId`, `Imie`, `Nazwisko`.

### Zadanie 4: Wiele wartości (IN)
Pokaż produkty należące do kategorii o identyfikatorach 1, 2 lub 3. Zwróć `ProduktId`, `Nazwa`, `KategoriaId`.

### Zadanie 5: Ograniczenie liczby wyników (TOP)
Pokaż 5 najdroższych produktów (`CenaNetto`). Zwróć `ProduktId`, `Nazwa`, `CenaNetto`.

### Zadanie 6: CASE – przedziały cenowe
Dodaj kolumnę `PrzedzialCenowy` z wartościami: `Tani` (<50), `Średni` (≤500), `Drogi` (>500).

### Zadanie 7: DISTINCT – miasta
Wypisz unikalne miasta klientów, posortowane alfabetycznie.

### Zadanie 8: Funkcje daty
Policz liczbę dni od złożenia zamówienia do dziś (`DATEDIFF`). Zwróć `ZamowienieId`, `DniOdZamowienia`.

### Zadanie 9: Funkcje tekstowe
Znormalizuj nazwy produktów: `UPPER(TRIM(Nazwa))` jako `NazwaNorm`. Zwróć `ProduktId`, `NazwaNorm`.

### Zadanie 10: Segmentacja zamówień
Wyznacz etykietę `Segment` `Duże/Małe` na podstawie sumy pozycji (`SUM(Ilosc * CenaNetto) > 500`). Zwróć `ZamowienieId`, `Segment`.


# Ćwiczenia praktyczne T-SQL

## Instrukcja
- Wykonaj ćwiczenia korzystając z bazy danych `SklepInternetowy`
- Każde ćwiczenie ma poziom trudności: ⭐ (łatwe), ⭐⭐ (średnie), ⭐⭐⭐ (trudne)
- Rozwiązania znajdziesz w pliku `rozwiazania-cwiczen.md`

---

## Rozdział 1: Warunki ograniczające

### Ćwiczenie 1.1 - LIKE ⭐
Napisz zapytania, które zwrócą:
1. Wszystkich klientów, których nazwisko kończy się na "ski" lub "ska"
2. Produkty, które w nazwie mają dokładnie 10 znaków
3. Pracowników, których imię zaczyna się od litery z przedziału A-M
4. Adresy email zawierające domenę "gmail.com"
5. Produkty, których kod składa się z 3 liter i 3 cyfr (np. ABC123)

### Ćwiczenie 1.2 - BETWEEN ⭐⭐
Napisz zapytania, które zwrócą:
1. Zamówienia złożone w ostatnim kwartale 2023 roku
2. Produkty o cenie między 50 a 150 zł, posortowane malejąco po cenie
3. Pracowników zatrudnionych między 2020 a 2022 rokiem
4. Zamówienia o wartości między 1000 a 5000 zł (musisz obliczyć wartość)
5. Klientów, którzy zarejestrowali się w weekendy (sobota-niedziela)

### Ćwiczenie 1.3 - IS NULL ⭐
Napisz zapytania, które zwrócą:
1. Produkty bez przypisanego opisu
2. Klientów bez numeru telefonu, ale z adresem email
3. Zamówienia, które nie zostały jeszcze zrealizowane (DataRealizacji IS NULL)
4. Pracowników bez przełożonego (ManagerID IS NULL)
5. Liczbę produktów z uzupełnioną i nieuzupełnioną wagą

### Ćwiczenie 1.4 - IN ⭐⭐
Napisz zapytania, które zwrócą:
1. Zamówienia z miast: Warszawa, Kraków, Wrocław, Poznań
2. Produkty z kategorii o ID: 1, 3, 5, ale tylko te, które są dostępne (stan > 0)
3. Pracowników z departamentów, w których średnia pensja przekracza 5000 zł
4. Klientów, którzy złożyli zamówienia w styczniu 2024
5. Produkty, które nigdy nie były zamawiane

### Ćwiczenie 1.5 - Łączone warunki ⭐⭐⭐
Napisz zapytania łączące różne warunki:
1. Produkty z kategorii "Elektronika" (użyj JOIN), których nazwa zawiera "Pro" i cena jest między 1000 a 3000 zł
2. Zamówienia złożone przez klientów z Warszawy w 2024 roku, które nie zostały jeszcze dostarczone
3. Pracowników z departamentu IT lub Sales, zarabiających powyżej średniej dla swojego departamentu
4. Produkty, które mają w nazwie "laptop" lub "notebook", są dostępne (stan > 10) i kosztują mniej niż 5000 zł
5. Klientów, którzy złożyli przynajmniej 3 zamówienia w ostatnich 6 miesiącach

---

## Rozdział 2: ORDER BY i TOP

### Ćwiczenie 2.1 - ORDER BY ⭐
Napisz zapytania z sortowaniem:
1. Lista pracowników posortowana alfabetycznie po nazwisku, a następnie po imieniu
2. Produkty posortowane po cenie (od najtańszych), a przy tej samej cenie po nazwie
3. Zamówienia posortowane po dacie (od najnowszych), pokazujące tylko z ostatnich 30 dni
4. Kategorie posortowane po liczbie produktów (malejąco)
5. Klienci posortowani po łącznej wartości ich zamówień (malejąco)

### Ćwiczenie 2.2 - TOP ⭐⭐
Napisz zapytania z ograniczeniem wyników:
1. 5 najdroższych produktów z każdej kategorii
2. 10 ostatnio zatrudnionych pracowników
3. Top 20% klientów pod względem liczby zamówień
4. 3 najlepiej sprzedające się produkty w ostatnim miesiącu
5. Top 5 miast z największą liczbą zamówień (z WITH TIES dla remisów)

### Ćwiczenie 2.3 - Zaawansowane sortowanie ⭐⭐⭐
Napisz zapytania:
1. Produkty posortowane priorytetowo: najpierw promocyjne, potem po popularności (liczba sprzedanych)
2. Pracownicy posortowani po stażu pracy, ale kierownicy na początku
3. Zamówienia posortowane po statusie (własna kolejność: Nowe, W realizacji, Wysłane, Dostarczone, Anulowane)
4. Produkty z NULL w opisie na końcu listy, reszta alfabetycznie
5. Dynamiczne TOP N produktów, gdzie N zależy od kategorii (elektronika - top 10, książki - top 5, etc.)

---

## Rozdział 3: CASE i DISTINCT

### Ćwiczenie 3.1 - CASE ⭐⭐
Napisz zapytania używające CASE:
1. Klasyfikacja produktów: Tani (<100), Średni (100-500), Drogi (>500)
2. Status magazynowy: Brak (0), Krytyczny (1-5), Niski (6-20), Optymalny (>20)
3. Ocena klienta na podstawie liczby zamówień: Nowy (0-2), Stały (3-10), VIP (>10)
4. Przyznanie bonusu pracownikom: 5% dla stażu <2 lata, 10% dla 2-5 lat, 15% dla >5 lat
5. Priorytet dostawy na podstawie wartości zamówienia i miasta

### Ćwiczenie 3.2 - DISTINCT ⭐
Napisz zapytania z DISTINCT:
1. Lista unikalnych miast, z których pochodzą zamówienia
2. Unikalne kombinacje kategoria-dostawca dla produktów
3. Liczba unikalnych klientów, którzy złożyli zamówienia w każdym miesiącu 2024
4. Distinct na złączeniu - unikalne pary pracownik-manager
5. Porównanie COUNT(*) vs COUNT(DISTINCT) dla różnych kolumn

### Ćwiczenie 3.3 - Złożone zapytania ⭐⭐⭐
Połącz różne elementy:
1. Top 5 kategorii z największą liczbą unikalnych dostawców, z klasyfikacją "Zdywersyfikowana" (>5 dostawców) lub "Skoncentrowana"
2. Raport pracowników z poziomem wynagrodzenia (CASE), tylko dla działów z >5 osobami, posortowany po średniej działu
3. Analiza zamówień: użyj CASE do kategoryzacji wartości, DISTINCT do liczby unikalnych produktów, TOP do najlepszych dni
4. Ranking produktów w kategoriach z uwzględnieniem dostępności (CASE), unikalnych zamówień (DISTINCT) i sortowaniem
5. Dashboard kierowniczy: TOP 10 dni sprzedaży z klasyfikacją (Świetny/Dobry/Słaby), liczbą unikalnych klientów i produktów

---

## Rozdział 4: Funkcje daty i czasu

### Ćwiczenie 4.1 - Podstawowe operacje na datach ⭐
Napisz zapytania:
1. Wiek każdego pracownika w latach, miesiącach i dniach
2. Ile dni upłynęło od każdego zamówienia
3. W który dzień tygodnia najczęściej składane są zamówienia
4. Lista pracowników z rocznicą zatrudnienia w bieżącym miesiącu
5. Zamówienia złożone w ostatni piątek miesiąca

### Ćwiczenie 4.2 - Arytmetyka dat ⭐⭐
Napisz zapytania:
1. Przewidywana data dostawy (3 dni robocze od zamówienia, pomijając weekendy)
2. Pracownicy, którym przysługuje dodatkowy urlop (>5 lat w firmie)
3. Produkty, które nie były zamawiane od ponad 90 dni
4. Czas realizacji zamówień (różnica między zamówieniem a dostawą) w dniach i godzinach
5. Prognoza - które produkty skończą się za 30 dni przy obecnym tempie sprzedaży

### Ćwiczenie 4.3 - Formatowanie i grupowanie dat ⭐⭐
Napisz zapytania:
1. Raport miesięczny sprzedaży w formacie "Styczeń 2024: 125 000 zł"
2. Zamówienia pogrupowane po kwartałach z trendem (rosnący/malejący)
3. Analiza sprzedaży po dniach tygodnia i godzinach
4. Lista imienin pracowników na najbliższy miesiąc
5. Zestawienie lat przestępnych w historii zamówień

### Ćwiczenie 4.4 - Zaawansowane operacje ⭐⭐⭐
Napisz zapytania:
1. Analiza sezonowości - porównanie sprzedaży rok do roku po miesiącach
2. Czas obsługi klienta - średni czas między kolejnymi zamówieniami
3. Wykrywanie anomalii - zamówienia złożone poza godzinami pracy (pon-pt 8-17)
4. Kalendarz fiskalny - przypisanie zamówień do okresów rozliczeniowych
5. Analiza kohortowa - śledzenie klientów po miesiącu pierwszego zakupu

---

## Rozdział 5: Funkcje tekstowe

### Ćwiczenie 5.1 - Podstawowe operacje tekstowe ⭐
Napisz zapytania:
1. Wyświetl inicjały wszystkich pracowników
2. Zamień wszystkie numery telefonów na format XXX-XXX-XXX
3. Wyodrębnij nazwę użytkownika z adresu email (część przed @)
4. Stwórz skrócone nazwy produktów (max 20 znaków z "...")
5. Usuń wszystkie spacje z kodów pocztowych

### Ćwiczenie 5.2 - Wyszukiwanie i zamiana ⭐⭐
Napisz zapytania:
1. Znajdź produkty z błędnie wpisanymi cenami (zawierające litery)
2. Zamień wszystkie wystąpienia "str." na "strona" w opisach
3. Wyodrębnij numer domu z adresu (różne formaty)
4. Maskowanie danych - ukryj środkowe cyfry telefonu (XXX-***-XXX)
5. Znajdź i popraw błędne kody pocztowe (nie pasujące do XX-XXX)

### Ćwiczenie 5.3 - Łączenie i formatowanie ⭐⭐
Napisz zapytania:
1. Stwórz pełne adresy w formacie: ulica, kod miasto, kraj
2. Generuj kody SKU: pierwsze 3 litery kategorii + ID produktu
3. Formatuj kwoty z walutą i separatorami tysięcy
4. Stwórz listę produktów po przecinku dla każdego zamówienia
5. Generuj przyjazne URL z nazw produktów (małe litery, myślniki zamiast spacji)

### Ćwiczenie 5.4 - Zaawansowane operacje tekstowe ⭐⭐⭐
Napisz zapytania:
1. Walidacja i standaryzacja numerów NIP/REGON
2. Ekstrakcja tagów z opisów produktów (#elektronika #nowość)
3. Analiza częstości słów w opisach produktów
4. Fuzzy matching - znajdź podobne nazwy produktów (możliwe duplikaty)
5. Parsowanie logów - wyodrębnij datę, poziom, komunikat

---

## Rozdział 6: Funkcje logiczne

### Ćwiczenie 6.1 - Podstawowe operatory logiczne ⭐
Napisz zapytania:
1. Produkty dostępne do natychmiastowej wysyłki (stan > 0 AND aktywny = 1)
2. Zamówienia wymagające uwagi (opóźnione OR reklamacja OR wartość > 10000)
3. Pracownicy do awansu (staż > 3 lata AND ocena > 4 AND NOT kierownik)
4. Klienci do programu lojalnościowego (zamówienia > 5 OR wartość > 5000)
5. Produkty do przeceny (stan > 100 OR dni_na_magazynie > 180)

### Ćwiczenie 6.2 - Funkcje warunkowe ⭐⭐
Napisz zapytania używające IIF, COALESCE, NULLIF:
1. Oblicz rabat: 10% dla VIP, 5% dla stałych klientów, 0% dla pozostałych
2. Pokaż preferowany kontakt (telefon, jeśli brak to email, jeśli brak to "Brak kontaktu")
3. Bezpieczne dzielenie - unikaj dzielenia przez zero przy obliczaniu średniej ceny
4. Status dostępności z fallbackiem (sprawdź stan, potem u dostawcy, potem "Niedostępny")
5. Dynamiczne przypisanie do regionu na podstawie kodu pocztowego

### Ćwiczenie 6.3 - EXISTS i podzapytania ⭐⭐⭐
Napisz zapytania:
1. Klienci, którzy zamówili każdy produkt z kategorii "Bestsellery"
2. Produkty, które są droższe od wszystkich produktów swojej kategorii z poprzedniego roku
3. Pracownicy, którzy obsłużyli zamówienia we wszystkich miastach
4. Kategorie, w których żaden produkt nie był zwrócony
5. Dostawcy, których wszystkie produkty mają ocenę > 4

### Ćwiczenie 6.4 - Złożona logika biznesowa ⭐⭐⭐
Zaimplementuj złożone reguły:
1. System punktacji klientów: punkty za częstotliwość, wartość, brak zwrotów, polecenia
2. Automatyczne przydzielanie priorytetów zamówień na podstawie wielu kryteriów
3. Wykrywanie podejrzanych transakcji (różne kryteria dla różnych kategorii)
4. Optymalizacja stanów magazynowych z uwzględnieniem sezonowości i trendów
5. Rekomendacje produktów na podstawie historii i podobieństw

---

## Rozdział 7: Projekt końcowy

### Projekt: System raportowania dla sklepu internetowego ⭐⭐⭐

Stwórz kompletny zestaw zapytań dla systemu raportowania:

1. **Dashboard sprzedażowy**
   - Sprzedaż dzienna/miesięczna/roczna z porównaniem do poprzedniego okresu
   - TOP 10 produktów i kategorii
   - Analiza geograficzna sprzedaży
   - Trendy i sezonowość

2. **Analiza klientów**
   - Segmentacja klientów (RFM - Recency, Frequency, Monetary)
   - Customer Lifetime Value
   - Analiza koszyka zakupowego
   - Wskaźniki retencji

3. **Zarządzanie magazynem**
   - Alerty o niskich stanach
   - Analiza rotacji towaru
   - Produkty zalegające
   - Prognozowanie zapotrzebowania

4. **Analiza pracowników**
   - Efektywność sprzedażowa
   - Ranking pracowników
   - Analiza czasu obsługi
   - Struktura wynagrodzeń

5. **Raporty finansowe**
   - Marże na produktach/kategoriach
   - Analiza zwrotów i reklamacji
   - Należności i zobowiązania
   - Prognoza przychodów

### Wymagania techniczne:
- Użyj wszystkich poznanych elementów języka T-SQL
- Zapytania muszą być wydajne (przemyśl indeksy)
- Dodaj komentarze wyjaśniające logikę biznesową
- Przygotuj przykładowe wyniki dla prezentacji

---

## Dodatkowe wyzwania

### Wyzwanie 1: Optymalizacja ⚡
Znajdź i zoptymalizuj 5 najwolniejszych zapytań w bazie. Użyj planów wykonania.

### Wyzwanie 2: Migracja danych 🔄
Napisz skrypt migrujący dane ze starego formatu do nowego z walidacją.

### Wyzwanie 3: Audyt zmian 📝
Stwórz system śledzenia zmian w kluczowych tabelach.

### Wyzwanie 4: Generator danych testowych 🎲
Napisz procedurę generującą realistyczne dane testowe.

### Wyzwanie 5: Analiza anomalii 🔍
Stwórz zapytania wykrywające nietypowe wzorce w danych.
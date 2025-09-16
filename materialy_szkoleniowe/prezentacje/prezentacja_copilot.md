# Microsoft Copilot - Szkolenie Praktyczne
## Zwiększ swoją produktywność z AI w Microsoft 365

---

## Agenda szkolenia

1. **Podstawy Copilot i integracja z Microsoft 365** (60 min)
2. **Praktyczne zastosowania w Microsoft Excel** (90 min)
3. **Integracja Copilot z Outlook i MS Teams** (60 min)
4. **Zaawansowane możliwości i automatyzacja** (90 min)
5. **Sesja Q&A i podsumowanie** (30 min)

---

# Moduł 1: Podstawy Copilot i integracja z Microsoft 365

---

## Co to jest Microsoft Copilot?

### Definicja
- **AI-powered assistant** zintegrowany z Microsoft 365
- Wykorzystuje modele językowe do zwiększenia produktywności
- Działa w kontekście Twoich danych i aplikacji

### Kluczowe cechy
- 🤖 **Inteligentna automatyzacja** zadań
- 📊 **Analiza danych** w czasie rzeczywistym
- 📝 **Generowanie treści** na podstawie kontekstu
- 🔐 **Bezpieczeństwo** na poziomie enterprise

---

## Architektura Copilot

```
┌─────────────────┐
│   Użytkownik    │
└────────┬────────┘
         │
┌────────▼────────┐
│  Microsoft 365  │
│   Applications  │
└────────┬────────┘
         │
┌────────▼────────┐
│    Copilot      │
│  Service Layer  │
└────────┬────────┘
         │
┌────────▼────────┐
│   Large Language│
│     Models      │
└─────────────────┘
```

---

## Kluczowe funkcje Copilot

### 1. Przetwarzanie języka naturalnego
- Rozumienie poleceń w języku potocznym
- Kontekstowa interpretacja zapytań

### 2. Integracja z danymi
- Dostęp do plików OneDrive
- Analiza danych z SharePoint
- Praca z kalendarzem i emailami

### 3. Generowanie treści
- Tworzenie dokumentów
- Generowanie prezentacji
- Automatyczne podsumowania

---

## Integracja z aplikacjami Microsoft 365

### 📊 Excel
- Analiza danych
- Tworzenie wykresów
- Generowanie formuł

### 📧 Outlook
- Pisanie emaili
- Zarządzanie kalendarzem
- Podsumowania korespondencji

### 💬 Teams
- Notatki ze spotkań
- Podsumowania czatów
- Planowanie zadań

### 📝 Word
- Tworzenie dokumentów
- Edycja i formatowanie
- Generowanie szablonów

---

## Demo: Interfejs Copilot

### Podstawowe elementy interfejsu

1. **Pasek Copilot**
   - Lokalizacja: prawy panel aplikacji
   - Ikona: 🤖

2. **Pole promptu**
   - Wprowadzanie poleceń
   - Sugestie kontekstowe

3. **Historia konwersacji**
   - Poprzednie zapytania
   - Możliwość kontynuacji

---

## Podstawowe operacje

### 1. Aktywacja Copilot
```
Kliknij ikonę Copilot → Wprowadź prompt → Enter
```

### 2. Typy promptów
- **Polecenia**: "Stwórz wykres sprzedaży"
- **Pytania**: "Jaka była suma przychodów w Q3?"
- **Prośby o analizę**: "Przeanalizuj trendy w danych"

### 3. Najlepsze praktyki
- ✅ Bądź konkretny
- ✅ Podawaj kontekst
- ✅ Używaj jasnego języka
- ❌ Unikaj dwuznaczności

---

# Moduł 2: Praktyczne zastosowania w Microsoft Excel

---

## Copilot w Excel - Możliwości

### 🚀 Przyspieszenie pracy
- Automatyczne tworzenie formuł
- Szybka analiza danych
- Generowanie wykresów

### 📊 Analiza danych
- Identyfikacja trendów
- Wykrywanie anomalii
- Predykcje i prognozy

### 📝 Raportowanie
- Automatyczne podsumowania
- Tworzenie dashboardów
- Eksport wyników

---

## Szybkie tworzenie dokumentów

### Przykład 1: Raport sprzedaży
```prompt
"Stwórz raport sprzedaży dla danych z kolumn A-D, 
uwzględnij podsumowanie miesięczne i wykres trendu"
```

### Przykład 2: Analiza budżetu
```prompt
"Przeanalizuj budżet z arkusza 'Budget2024' i wskaż 
największe odchylenia od planu"
```

### Przykład 3: Dashboard KPI
```prompt
"Stwórz dashboard z kluczowymi wskaźnikami wydajności 
na podstawie danych sprzedażowych"
```

---

## Automatyczne podsumowania

### Funkcje podsumowujące

1. **Statystyki opisowe**
   ```prompt
   "Pokaż statystyki dla danych sprzedażowych: 
   średnia, mediana, odchylenie standardowe"
   ```

2. **Analiza porównawcza**
   ```prompt
   "Porównaj wyniki Q1 z Q2 i wskaż główne różnice"
   ```

3. **Identyfikacja wzorców**
   ```prompt
   "Znajdź wzorce w danych klientów i zaproponuj segmentację"
   ```

---

## Generowanie i edycja dokumentów

### Tworzenie od podstaw
```prompt
"Stwórz szablon faktury z polami: nazwa firmy, NIP, 
pozycje faktury, suma netto/brutto, VAT"
```

### Modyfikacja istniejących
```prompt
"Dodaj do raportu sekcję z prognozą na kolejny kwartał 
bazując na trendzie z ostatnich 6 miesięcy"
```

### Formatowanie
```prompt
"Sformatuj tabelę sprzedaży: nagłówki pogrubione, 
naprzemienne kolory wierszy, suma na dole"
```

---

## Ćwiczenie praktyczne 1: Tworzenie treści

### Zadanie
Stwórz raport miesięczny sprzedaży używając Copilot

### Kroki:
1. Otwórz Excel z danymi sprzedażowymi
2. Aktywuj Copilot
3. Wprowadź prompt:
   ```
   "Stwórz raport sprzedaży za ostatni miesiąc zawierający:
   - Podsumowanie całkowitej sprzedaży
   - Top 5 produktów
   - Wykres sprzedaży dziennej
   - Porównanie z poprzednim miesiącem"
   ```
4. Przejrzyj i dostosuj wynik

---

## Ćwiczenie praktyczne 2: Personalizacja szablonów

### Zadanie
Dostosuj szablon budżetu do potrzeb działu

### Kroki:
1. Załaduj standardowy szablon budżetu
2. Użyj Copilot do personalizacji:
   ```
   "Dostosuj szablon budżetu dla działu IT:
   - Dodaj kategorie: sprzęt, oprogramowanie, szkolenia
   - Stwórz formułę automatycznego podziału kosztów
   - Dodaj wizualizację wydatków miesięcznych"
   ```
3. Zapisz jako nowy szablon

---

# Moduł 3: Integracja Copilot z Outlook i MS Teams

---

## Copilot w Outlook

### 📧 Zarządzanie emailami
- Automatyczne odpowiedzi
- Podsumowania długich wątków
- Priorytetyzacja wiadomości

### 📅 Kalendarz
- Planowanie spotkań
- Znajdowanie wolnych terminów
- Automatyczne przypomnienia

### 📋 Zadania
- Tworzenie list TODO z emaili
- Śledzenie terminów
- Delegowanie zadań

---

## Automatyzacja zarządzania kalendarzem

### Planowanie spotkań
```prompt
"Znajdź wolny termin na spotkanie 1-godzinne 
z zespołem w przyszłym tygodniu"
```

### Optymalizacja kalendarza
```prompt
"Przeanalizuj mój kalendarz i zaproponuj bloki czasu 
na pracę skupioną"
```

### Przygotowanie do spotkań
```prompt
"Podsumuj emaile i dokumenty związane ze spotkaniem 
o budżecie jutro o 10:00"
```

---

## Generowanie e-maili

### Przykłady promptów

1. **Email biznesowy**
   ```prompt
   "Napisz profesjonalny email do klienta z podsumowaniem 
   naszego spotkania i kolejnymi krokami"
   ```

2. **Odpowiedź na reklamację**
   ```prompt
   "Stwórz uprzejmą odpowiedź na reklamację klienta, 
   przeproś i zaproponuj rozwiązanie"
   ```

3. **Zaproszenie na spotkanie**
   ```prompt
   "Wygeneruj zaproszenie na spotkanie kwartalne 
   z agendą i materiałami do przygotowania"
   ```

---

## Podsumowania i notatki

### Automatyczne podsumowania
- Długich wątków email
- Spotkań Teams
- Dokumentów załączonych

### Tworzenie notatek
```prompt
"Stwórz notatkę ze spotkania na podstawie transkrypcji, 
wyodrębnij kluczowe decyzje i zadania"
```

### Raportowanie
```prompt
"Przygotuj tygodniowy raport statusu projektu 
na podstawie emaili i spotkań"
```

---

## Praktyczne zadanie: Konfiguracja w Outlook

### Krok 1: Aktywacja Copilot
1. Otwórz Outlook
2. Przejdź do Ustawień
3. Włącz Copilot w sekcji "Dodatki"

### Krok 2: Pierwsze użycie
1. Stwórz nowy email
2. Kliknij ikonę Copilot
3. Wybierz "Pomóż mi napisać"

### Krok 3: Dostosowanie
1. Ustaw preferencje języka
2. Wybierz styl komunikacji
3. Zapisz szablony

---

# Moduł 4: Zaawansowane możliwości i automatyzacja

---

## Tworzenie niestandardowych szablonów

### Szablony dla Excel

1. **Szablon raportu finansowego**
   ```prompt
   "Stwórz szablon raportu finansowego z:
   - Automatycznymi formułami KPI
   - Wykresami dynamicznymi
   - Formatowaniem warunkowym dla odchyleń"
   ```

2. **Szablon analizy sprzedaży**
   ```prompt
   "Zaprojektuj szablon do analizy sprzedaży z:
   - Segmentacją klientów
   - Analizą produktową
   - Prognozowaniem trendu"
   ```

---

## Prompty dla dokumentów księgowych

### Przykłady specjalistycznych promptów

1. **Bilans**
   ```prompt
   "Przygotuj bilans na podstawie danych z systemu księgowego,
   sprawdź zgodność aktywów i pasywów"
   ```

2. **Rachunek zysków i strat**
   ```prompt
   "Wygeneruj RZiS porównawczy za ostatnie 3 lata 
   z analizą zmian i komentarzem"
   ```

3. **Analiza przepływów**
   ```prompt
   "Stwórz analizę cash flow z podziałem na działalność 
   operacyjną, inwestycyjną i finansową"
   ```

---

## Automatyzacja analiz

### Analiza predykcyjna
```prompt
"Na podstawie danych historycznych stwórz model predykcyjny 
sprzedaży na kolejne 6 miesięcy"
```

### Analiza what-if
```prompt
"Przeprowadź analizę scenariuszową: co się stanie 
jeśli koszty wzrosną o 10%, a sprzedaż spadnie o 5%"
```

### Optymalizacja
```prompt
"Zaproponuj optymalny mix produktowy maksymalizujący 
marżę przy ograniczeniach produkcyjnych"
```

---

## Generowanie dynamicznych wizualizacji

### Typy wizualizacji

1. **Dashboardy interaktywne**
   - Wykresy reagujące na filtry
   - Drill-down do szczegółów
   - Real-time updates

2. **Mapy ciepła**
   - Analiza korelacji
   - Identyfikacja hot-spotów
   - Wizualizacja trendów

3. **Wykresy zaawansowane**
   - Waterfall charts
   - Sankey diagrams
   - Bullet charts

---

## Przykład: Dashboard sprzedażowy

```prompt
"Stwórz interaktywny dashboard sprzedażowy zawierający:
1. KPI tiles (sprzedaż, marża, liczba klientów)
2. Wykres trendu sprzedaży z prognozą
3. Mapę sprzedaży według regionów
4. Top 10 produktów - wykres słupkowy
5. Analiza YoY i MoM
6. Filtry: okres, region, kategoria produktu"
```

### Rezultat
- Dashboard automatycznie aktualizowany
- Możliwość eksportu do PDF/PowerPoint
- Udostępnianie online przez SharePoint

---

## Najlepsze praktyki

### 1. Pisanie promptów
- **Konkretność**: Podawaj szczegóły
- **Kontekst**: Opisz cel analizy
- **Format**: Określ oczekiwany output

### 2. Iteracja
- Zacznij od prostego promptu
- Doprecyzowuj wymagania
- Testuj różne podejścia

### 3. Weryfikacja
- Zawsze sprawdzaj wyniki
- Porównuj z danymi źródłowymi
- Waliduj formuły i obliczenia

---

## Podsumowanie i Q&A

### Co osiągnęliśmy?
✅ Poznanie możliwości Copilot  
✅ Praktyczne zastosowanie w Excel i Outlook  
✅ Tworzenie zaawansowanych analiz  
✅ Automatyzacja rutynowych zadań  

### Kolejne kroki
1. Praktyka z własnymi danymi
2. Eksperymentowanie z promptami
3. Dzielenie się wiedzą w zespole

### Pytania?
🤔 Czas na Wasze pytania i dyskusję!

---

## Dziękuję za uwagę!

### Kontakt
📧 copilot.support@company.com  
📚 Dodatkowe materiały: SharePoint/Szkolenia/Copilot  
💬 Teams: #copilot-community  

### Pamiętaj!
> "Copilot to narzędzie - Ty jesteś ekspertem!"
# Rozwiązania i wskazówki — Ćwiczenia Copilot w M365

## 1. Podsumowanie arkusza i tabela przestawna
- Prompt: "Przeanalizuj arkusz Sprzedaż_2024 i wypunktuj 5 kluczowych trendów."
- Prompt: "Utwórz tabelę przestawną z przychodem wg Region (wiersze) i Kwartał (kolumny), oraz policz sumę przychodu."
- Sprawdź: czy zakres danych jest poprawny, czy nazwy pól odpowiadają kolumnom.

## 2. Formuła XLOOKUP
- Prompt: "Zaproponuj formułę XLOOKUP do wyszukania ceny po kodzie produktu w tabeli Produkty[Kod, Cena]. Wyjaśnij działanie."
- Oczekiwane: =XLOOKUP(A2; Produkty[Kod]; Produkty[Cena]; "Brak") z lokalizacją separatorów zależną od ustawień regionalnych.

## 3. Wykres trendu
- Prompt: "Stwórz wykres liniowy przychodów z zakresu Arkusz!B2:B13 (miesiące) i Arkusz!C2:C13 (przychód). Dodaj tytuł 'Trend przychodu 2024' i legendę."
- Zweryfikuj dobór danych i opis osi.

## 4. Szkic odpowiedzi e‑mail
- Prompt: "Stwórz profesjonalny szkic odpowiedzi (120–150 słów), podziękuj, streść wątek i zaproponuj 3 kolejne kroki. Podaj 3 warianty tonu: neutralny, partnerski, formalny."
- Sprawdź zgodność faktów i adresatów.

## 5. Podsumowanie wątku i kroki
- Prompt: "Podsumuj wątek e‑mail (główne ustalenia, otwarte pytania, ryzyka). Zaproponuj kolejne kroki z terminami."

## 6. Notatki po spotkaniu w Teams
- Prompt: "Wygeneruj notatki, listę decyzji i zadań z przypisaniem właścicieli i terminów na podstawie transkrypcji spotkania." 
- Upewnij się, że transkrypcja jest dostępna.

## 7. Szablon raportu tygodniowego sprzedaży
- Struktura: KPI tygodnia, porównanie do celu, insighty, ryzyka, plan działań.
- Prompt: "Używając danych z folderu Zespół/Sprzedaż/2024, wygeneruj raport tygodniowy wg szablonu."

## 8. Pipeline analityczny kosztów
- Krok 1: Import i czyszczenie (format dat, brakujące wartości, kategorie kosztów)
- Krok 2: Analizy (tabela przestawna: kategoria × miesiąc; KPI: suma, średnia, odchylenie)
- Krok 3: Wizualizacje (słupkowy wg kategorii, linia trendu miesięcznego)
- Prompt: "Zbuduj raport kosztów z ww. krokami i opisz kluczowe wnioski."
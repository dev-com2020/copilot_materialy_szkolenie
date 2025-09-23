---
title: Participant Workbook – Microsoft Copilot i LLM
author: Zespół Szkoleniowy
lang: pl
---

# Cele nauki

- Zrozumiesz, jak działają LLM i Microsoft Copilot.
- Nauczysz się pisać skuteczne prompty.
- Przećwiczysz zastosowania: streszczenia, wyjaśnienia, prezentacje, e‑maile, analiza danych, HR.
- Poznasz zasady odpowiedzialnego korzystania.

# 1. Wprowadzenie do LLM i Copilot

LLM przewiduje kolejne tokeny na podstawie kontekstu. Copilot łączy model z Twoimi danymi i uprawnieniami w Microsoft 365.

## Kluczowe pojęcia

- Grounding: osadzanie odpowiedzi w źródłach (pliki, e‑maile, czaty).
- Narzędzia: wyszukiwanie, analiza, transformacje treści.
- Halucynacje: prawdopodobne, lecz niekoniecznie prawdziwe odpowiedzi – wymagają weryfikacji.

# 2. Inżynieria promptów

## Szablon promptu

```
Rola: [np. analityk finansowy]
Cel: [np. 1‑stronicowe podsumowanie wyników Q2]
Kontekst: [np. plik CSV ze sprzedażą, definicje KPI]
Ograniczenia: [np. max 150 słów, bez żargonu]
Format: [np. sekcje: KPI, Insight, Ryzyko, Działania]
Kryteria jakości: [np. 3 zweryfikowane wnioski]
```

## Wzorce promptów

1. Streszcz do 150 słów w 3 sekcjach: ...
2. Wyjaśnij dla CFO/nowicjusza ...
3. Porównaj A/B wg kryteriów ...
4. Przepisz, skracając o 30%, ton: ...
5. Przetłumacz, zachowując żargon ...
6. Wyodrębnij pola JSON: ...
7. Ustrukturyzuj tabelę: kolumny ..., sortuj po ...
8. Zaplanuj 30 dni: kamienie milowe ...
9. Przeanalizuj KPI, wskaż anomalie ...
10. Oceń tekst wg kryteriów ..., rekomendacje ...

# 3. Praktyczne zastosowania

## Wyszukiwanie i analiza

Przykład: „Zbierz z ostatnich 90 dni 5 najważniejszych decyzji projektowych dot. ‘Projekt Orion’. Dodaj źródła i daty.”

## Streszczanie dokumentów

Streść do 150–300 słów; sekcje: Wnioski, Ryzyka (RAG), Działania.

## Wyjaśnianie zagadnień

Proś o analogie, kroki, krótkie quizy.

## Tworzenie i edycja treści

Briefy, oferty, prezentacje, polityki, ogłoszenia, regulaminy.

## Parafraza i tłumaczenie

Ustal odbiorcę i ton; poproś o 3 warianty.

## Raporty i dokumentacja

Szkielety dokumentów, checklisty, tabele ryzyk, plan wdrożenia.

## Redakcja i korekta

Spójność stylu, skrócenie/rozszerzenie, eliminacja błędów.

## Analiza danych i KPI

Pytania w języku naturalnym w Excelu, formuły, wykresy, komentarz.

# 4. Case studies (przykładowe prompty)

## Zarząd

„Jako Chief of Staff przygotuj 1‑pager o stanie ‘Program Transformacja’. Sekcje: Cel, Postęp (%), Ryzyka (RAG), Decyzje, Następne kroki (2 tygodnie).”

## Sprzedaż i marketing

„Przygotuj zarys 6‑slajdowej prezentacji usługi X dla branży spożywczej. Styl: rzeczowy, bez żargonu. Zakończ slajdem z CTA.”

## IT i finanse

„Z CSV ‘sprzedaz_Q2.csv’ policz przychód wg regionów i wskaż 3 anomalia m/m. Zwróć tabelę i 3 hipotezy.”

## HR i operacje

„Z 5 CV wybierz 3 najlepsze pod profil ‘Data Analyst’. Wypisz dopasowanie do must‑have i luki.”

# 5. Odpowiedzialne korzystanie

- Ograniczenia: halucynacje, brak gwarancji aktualności, wrażliwość na prompt.
- Etyka/prawo: brak dyskryminacji, prawa autorskie, RODO.
- Prywatność: nie wklejaj PII/IP; stosuj DLP; minimalizuj dane.
- Weryfikacja: proś o źródła, testuj na próbkach, zatwierdzaj ręcznie.

Checklist publikacji:

- Czy wynik ma źródła/cytowania?
- Czy zawiera dane wrażliwe? Jeśli tak – anonimizuj/usuń.
- Zgodność z politykami i prawem?
- Metryka jakości (precyzja, kompletność) spełniona?

# 6. Ćwiczenia praktyczne

Każde ćwiczenie: cel, kroki, prompt startowy, kryteria.

## Ćw. 1 – Fundamenty promptów (chat)

Cel: ustrukturyzowany prompt i iteracja.

Kroki: 1) Rola i cel, 2) Kontekst i ograniczenia, 3) 3 warianty, 4) Doprecyzuj.

Start:

```
Jesteś redaktorem. Napisz zwięzłe ogłoszenie o wdrożeniu polityki pracy zdalnej. Odbiorca: wszyscy pracownicy. Długość: 120–150 słów. Ton: klarowny, przyjazny. Zakończ checklistą 3 rzeczy do zrobienia.
```

Kryteria: klarowność, zwięzłość, 3 konkretne działania.

## Ćw. 2 – Podsumowanie dokumentu (Word/chat)

Użyj `assets/texts/raport_projekt_orion.txt`.

Start:

```
Stwórz streszczenie do 180 słów: Cel, Postęp, Ryzyka (RAG), Działania na 14 dni. Dodaj 3 cytaty z dokumentu z numerami sekcji.
```

Kryteria: zgodność z treścią, czytelne RAG, cytowania.

## Ćw. 3 – Prezentacja (PowerPoint)

Start:

```
Przygotuj zarys 6‑slajdowej prezentacji oferty usługi "Audyt kosztów IT": Problem, Rozwiązanie, Metoda, Case, ROI, CTA. Dodaj notatki prelegenta.
```

Kryteria: logika, jasny CTA.

## Ćw. 4 – E‑mail (Outlook/Teams)

Użyj `assets/texts/email_klient.txt`.

Start:

```
Przeredaguj e‑mail do klienta, skracając o 30%, zachowując uprzejmy i stanowczy ton. Dodaj 2 propozycje terminów i następne kroki.
```

Kryteria: krótszy, konkretne terminy.

## Ćw. 5 – Analiza danych (Excel/Copilot)

Użyj `assets/data/sprzedaz_Q2.csv`.

Start:

```
Policz przychód, koszt i marżę % wg regionu i produktu. Wskaż top 3 kombinacje wg marży i opisz 3 wnioski w 80–120 słowach. Zwróć tabelę i komentarz dla zarządu.
```

Kryteria: poprawne sumy, marża %, 3 insighty.

## Ćw. 6 – HR: selekcja CV (Word/chat)

Użyj `assets/hr/cv1.txt`, `cv2.txt`, `cv3.txt`.

Start:

```
Profil: Data Analyst (SQL, Excel, Power BI; 2+ lata; ang. B2). Oceń 3 CV: must‑have/nice‑to‑have, luki, rekomendacja (hire/hold/no). Zaproponuj 5 pytań na rozmowę.
```

Kryteria: jawne kryteria, uzasadnienie.

## Ćw. 7 – IT: wyjaśnij kod i testy (chat)

Użyj `assets/code/sumBy.js`.

Start:

```
Wyjaśnij funkcję i zaproponuj 5 testów (w tym brzegowe). Wskaż ryzyka wydajności dla dużych tablic.
```

Kryteria: trafne testy, jasne wyjaśnienie.

## Ćw. 8 – Raport dla zarządu (Word/chat)

Start:

```
Na podstawie streszczenia z Ćw. 2 przygotuj 1‑stronicowy raport: KPI (tabela), 3 ryzyka (RAG z właścicielami), rekomendacje na 30 dni, decyzje w tym tygodniu. Max 250 słów.
```

Kryteria: konkret, właściciele, decyzje.

# 7. Dodatki

## Karta Promptu

Zob. `assets/templates/karta_promptu.md`

## Mini‑quiz (10 pytań)

Zob. `assets/quiz/quiz.md`

---

Powodzenia! Iteruj prompt i weryfikuj wyniki.


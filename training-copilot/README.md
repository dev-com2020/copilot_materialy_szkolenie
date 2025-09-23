# Szkolenie: Microsoft Copilot i skuteczne wykorzystanie LLM

Ten pakiet zawiera komplet materiałów szkoleniowych: workbook dla uczestników, przewodnik dla prowadzącego, slajdy (Markdown do eksportu na PPTX) oraz zestaw plików do ćwiczeń.

## Struktura katalogów

```
training-copilot/
├─ README.md
├─ workbook/
│  └─ participant-workbook.md
├─ trainer/
│  └─ trainer-guide.md
├─ slides/
│  └─ slides.md
├─ assets/
│  ├─ data/
│  │  └─ sprzedaz_Q2.csv
│  ├─ texts/
│  │  ├─ raport_projekt_orion.txt
│  │  └─ email_klient.txt
│  ├─ hr/
│  │  ├─ cv1.txt
│  │  ├─ cv2.txt
│  │  └─ cv3.txt
│  ├─ code/
│  │  └─ sumBy.js
│  ├─ templates/
│  │  └─ karta_promptu.md
│  └─ quiz/
│     └─ quiz.md
└─ scripts/
   └─ export.sh
```

## Szybki start

1. Otwórz `workbook/participant-workbook.md` – to główny materiał dla uczestników (teoria + ćwiczenia).
2. Prowadzący: zobacz `trainer/trainer-guide.md` (agenda minutowa, wskazówki, demoskrypty).
3. Slajdy: `slides/slides.md` – przygotowane do eksportu do PPTX przez Pandoc.
4. Pliki do ćwiczeń znajdziesz w `assets/`.

## Eksport do DOCX/PPTX (opcjonalnie)

Do eksportu używamy Pandoc.

### A) Szybko przez skrypt

Wykonaj w terminalu w katalogu głównym repozytorium:

```bash
bash scripts/export.sh
```

Wyniki pojawią się w katalogu `dist/`:
- Participant-Workbook.docx
- Trainer-Guide.docx
- Slides.pptx
- Karta-Promptu.docx

### B) Ręcznie (jeśli wolisz)

```bash
mkdir -p dist
pandoc -s -o dist/Participant-Workbook.docx workbook/participant-workbook.md
pandoc -s -o dist/Trainer-Guide.docx trainer/trainer-guide.md
pandoc -s -o dist/Slides.pptx slides/slides.md
pandoc -s -o dist/Karta-Promptu.docx assets/templates/karta_promptu.md
```

## Instalacja Pandoc (jeśli brak)

Przykładowo na Debian/Ubuntu:

```bash
sudo apt-get update -y && sudo apt-get install -y pandoc
```

Jeśli nie masz uprawnień administratora lub brak dostępu do Internetu, możesz korzystać bezpośrednio z plików Markdown.

## Licencja i wykorzystanie

Materiały możesz modyfikować i wykorzystywać wewnątrz organizacji. Pamiętaj o odpowiedzialnym korzystaniu z SI (prywatność, zgodność, prawa autorskie).


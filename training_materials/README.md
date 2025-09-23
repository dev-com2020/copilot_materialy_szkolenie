# Szkolenie: Microsoft Copilot i LLM – materiały

## Struktura katalogów
- `data/` – pliki źródłowe do ćwiczeń (CSV/TXT)
- `outputs/` – wygenerowane pliki (DOCX/PPTX/XLSX)
- `scripts/` – skrypty pomocnicze

## Szybki start
1. (Opcjonalnie) Edytuj pliki w `data/`.
2. Uruchom generator:
   ```bash
   python3 /workspace/training_materials/scripts/generate_docs.py
   ```
3. Gotowe pliki znajdziesz w `outputs/`.

## Zawartość `outputs/`
- `Syllabus_Copilot.docx` – agenda i cele szkolenia
- `Szablon_SOP.docx` – szablon procedury SOP
- `Brief_CFO.docx` – szkic briefu CFO (z fragmentem transkryptu)
- `HR_Screening_Template.docx` – szablon oceny CV
- `Prezentacja_Warsztat.pptx` – konspekt prezentacji
- `Budzet_Q1.xlsx` – przykładowy budżet Q1

## Dane ćwiczeniowe (`data/`)
- `sales.csv` – sprzedaż Q1 (Alpha/Beta, North/South)
- `transcript.txt` – fragment transkryptu spotkania
- `cv_*.txt` – 4 krótkie CV

## Wymagania
Skrypt wykorzystuje: `python-docx`, `python-pptx`, `openpyxl`. W razie potrzeby:
```bash
python3 -m pip install --user --break-system-packages python-docx python-pptx openpyxl
```
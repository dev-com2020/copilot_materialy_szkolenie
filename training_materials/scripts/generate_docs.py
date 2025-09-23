#!/usr/bin/env python3
import csv
import os
from datetime import datetime

# Lazy imports with fallback messages
try:
	from docx import Document
	from docx.shared import Pt, Inches
	from docx.enum.text import WD_ALIGN_PARAGRAPH
except Exception as e:
	Document = None

try:
	from pptx import Presentation
	from pptx.util import Inches as PptInches, Pt as PptPt
	from pptx.enum.text import PP_ALIGN
except Exception:
	Presentation = None

try:
	import openpyxl
	from openpyxl.styles import Font, Alignment, PatternFill, NamedStyle
	from openpyxl.utils import get_column_letter
except Exception:
	openpyxl = None

BASE_DIR = "/workspace/training_materials"
DATA_DIR = os.path.join(BASE_DIR, "data")
OUT_DIR = os.path.join(BASE_DIR, "outputs")

os.makedirs(OUT_DIR, exist_ok=True)


def generate_docx_files():
	if Document is None:
		print("python-docx not available; skipping DOCX generation")
		return []

	generated = []

	# 1) Syllabus / Agenda
	doc = Document()
	doc.add_heading("Szkolenie: Microsoft Copilot i LLM – materiały", 0)
	p = doc.add_paragraph("Data wygenerowania: ")
	p.add_run(datetime.now().strftime("%Y-%m-%d %H:%M")).bold = True
	sections = [
		"1. Wprowadzenie do SI i Copilota",
		"2. Praktyczne zastosowania Microsoft Copilot",
		"3. Case study – zastosowania w działach firmy",
		"4. Odpowiedzialne korzystanie z Copilota",
		"5. Ćwiczenia praktyczne i Q&A",
	]
	doc.add_heading("Agenda", level=1)
	for s in sections:
		doc.add_paragraph(s, style="List Number")

	doc.add_heading("Cele szkolenia", level=1)
	for item in [
		"Zrozumienie działania LLM i Copilota",
		"Opanowanie skutecznych promptów",
		"Praktyka na plikach: Word/Excel/PPT/Outlook/Teams",
		"Świadome i odpowiedzialne użycie AI",
	]:
		doc.add_paragraph(item, style="List Bullet")

	syllabus_path = os.path.join(OUT_DIR, "Syllabus_Copilot.docx")
	doc.save(syllabus_path)
	generated.append(syllabus_path)

	# 2) SOP template
	sop = Document()
	sop.add_heading("Szablon SOP", 0)
	for h in [
		"Cel",
		"Zakres",
		"Definicje",
		"Procedura",
		"Role i odpowiedzialności",
		"KPI",
		"Załączniki",
	]:
		sop.add_heading(h, level=1)
		sop.add_paragraph("...")
	SOP_path = os.path.join(OUT_DIR, "Szablon_SOP.docx")
	sop.save(SOP_path)
	generated.append(SOP_path)

	# 3) Brief CFO from transcript
	transcript_file = os.path.join(DATA_DIR, "transcript.txt")
	brief = Document()
	brief.add_heading("Brief dla CFO – Q1", 0)
	brief.add_paragraph("Na podstawie transkryptu spotkania oraz danych sprzedażowych.")
	brief.add_heading("KPI Q1", level=1)
	brief.add_paragraph("• Przychód, wolumen, marża – do uzupełnienia w ćwiczeniu.")
	brief.add_heading("Ryzyka (priorytet/impact)", level=1)
	brief.add_paragraph("• Do identyfikacji na podstawie materiałów.")
	brief.add_heading("Decyzje do podjęcia", level=1)
	brief.add_paragraph("• Do uzupełnienia.")
	try:
		with open(transcript_file, encoding="utf-8") as f:
			content = f.read().strip()
			brief.add_heading("Załącznik: transkrypt (fragment)", level=1)
			brief.add_paragraph(content[:1000] + ("..." if len(content) > 1000 else ""))
	except FileNotFoundError:
		brief.add_paragraph("Brak pliku transkryptu.")
	brief_path = os.path.join(OUT_DIR, "Brief_CFO.docx")
	brief.save(brief_path)
	generated.append(brief_path)

	# 4) HR screening template
	hr = Document()
	hr.add_heading("Szablon screening CV – Analityk Danych – Finanse", 0)
	hr.add_paragraph("Kryteria must-have: SQL, Excel, IFRS")
	hr.add_paragraph("Kryteria nice-to-have: Power BI, Python, doświadczenie w finansach")
	hr.add_heading("Tabela oceny (do uzupełnienia)", level=1)
	hr.add_paragraph("Kandydat | Must-have spełnione | Nice-to-have | Scoring (0–5) | Uzasadnienie")
	hr_path = os.path.join(OUT_DIR, "HR_Screening_Template.docx")
	hr.save(hr_path)
	generated.append(hr_path)

	return generated


def generate_pptx_file():
	if Presentation is None:
		print("python-pptx not available; skipping PPTX generation")
		return None

	prs = Presentation()
	title_slide_layout = prs.slide_layouts[0]
	slide = prs.slides.add_slide(title_slide_layout)
	slide.shapes.title.text = "Microsoft Copilot – Warsztat"
	slide.placeholders[1].text = "LLM, Prompty, Praktyka w M365"

	bullet_slide_layout = prs.slide_layouts[1]
	s = prs.slides.add_slide(bullet_slide_layout)
	s.shapes.title.text = "Agenda"
	tf = s.placeholders[1].text_frame
	tf.clear()
	for item in [
		"Wprowadzenie do SI i Copilota",
		"Praktyczne zastosowania",
		"Case studies",
		"Odpowiedzialne użycie",
		"Ćwiczenia praktyczne",
	]:
		p = tf.add_paragraph()
		p.text = item
		p.level = 0

	ppt_path = os.path.join(OUT_DIR, "Prezentacja_Warsztat.pptx")
	prs.save(ppt_path)
	return ppt_path


def generate_xlsx_budget():
	if openpyxl is None:
		print("openpyxl not available; skipping XLSX generation")
		return None

	wb = openpyxl.Workbook()
	ds = wb.active
	ds.title = "Budżet"
	headers = ["Miesiąc", "Region", "Produkt", "Przychód", "Koszt", "Marża"]
	ds.append(headers)
	rows = [
		["2025-01", "North", "Alpha", 6000, 4200, 1800],
		["2025-01", "South", "Beta", 5200, 3900, 1300],
		["2025-02", "North", "Alpha", 7500, 5250, 2250],
		["2025-02", "South", "Beta", 4200, 3150, 1050],
		["2025-03", "North", "Alpha", 4500, 3300, 1200],
		["2025-03", "South", "Beta", 7735, 5800, 1935],
	]
	for r in rows:
		ds.append(r)

	# Basic styling
	head_font = Font(bold=True)
	fill = PatternFill(start_color="DDDDDD", end_color="DDDDDD", fill_type="solid")
	for cell in ds[1]:
		cell.font = head_font
		cell.fill = fill
		cell.alignment = Alignment(horizontal="center")

	for col in range(1, 7):
		ds.column_dimensions[get_column_letter(col)].width = 16

	xlsx_path = os.path.join(OUT_DIR, "Budzet_Q1.xlsx")
	wb.save(xlsx_path)
	return xlsx_path


def main():
	generated = []
	generated += generate_docx_files()
	ppt = generate_pptx_file()
	if ppt:
		generated.append(ppt)
	xlsx = generate_xlsx_budget()
	if xlsx:
		generated.append(xlsx)

	print("Wygenerowano:")
	for p in generated:
		print(" - ", p)

if __name__ == "__main__":
	main()
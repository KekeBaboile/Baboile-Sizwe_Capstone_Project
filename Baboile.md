# Sizwe Coffee (Pty) Ltd - Financial Analytics Capstone Project
**Witle Academy Capstone Repository** | **Student Submission**  
**Repository Name:** `Baboile_Sizwe_Capstone`  
**Author:** Keketso Ashley Baboile  

---

## Executive Summary

This repository contains the complete analytical workflow, financial models, SQL codebase, board memorandum, and presentation materials for the **Sizwe Coffee Financial Capstone Project**.

Sizwe Coffee closed FY2025 with gross sales revenue of **R480 000 023,35** (+8,84% YoY). Despite top-line growth, gross profit margin contracted from **34,69% to 33,00%** (-1,69 percentage points), forcing the company to draw down on its bank overdraft facility twice during the fiscal year. 

This project provides an empirical, data-driven diagnosis of FY2025 performance across five project phases and presents the financial business case for allocating an upcoming **R5 million strategic capital investment** to **Direct-to-Consumer (D2C) Subscription Expansion**.

---

## Core Diagnostic Findings Across Project Phases

### Phase 1: Control Total Reconciliation
* **Target Benchmark Reconciled**: Total FY2025 revenue was verified to **100,0% accuracy** at **R480 000 023,35** across 24 072 sales orders and 2 568 421 units sold.

### Phase 2: Gross Margin Drop Diagnosis (-1,69 ppt)
* **Disproving Sales Over-Discounting**: Average SKU discount rates remained flat (**4,83% in FY24 vs 4,78% in FY25**), disproving management's hypothesis of sales rep over-discounting.
* **COGS Inflation**: Cost of Goods Sold grew by **11,65%** (from R288,02M to R321,58M), growing **1,32 times faster than revenue (8,84%)**. Unhedged green coffee bean procurement inflation squeezed gross profit margins.

### Phase 3: Cash Flow & Hidden Commercial Drag
* **Working Capital Lockup**: Collections dropped to **81,54%** in FY2025, leaving **R88 599 406,09** locked in unpaid Accounts Receivable at year-end. Days Sales Outstanding (DSO) surged from **0,0 to 67,4 days**, causing the overdraft draws.
* **Below-COGS Commercial Expenses**: Wholesale incurred **R7 207 500,00** in supermarket listing fees and **R5 733 763,43** in trade promotions (**R12 941 263,43 total**).
* **True Channel Profitability**: While gross margins appeared identical (~33,00%), deducting commercial fees revealed that **Subscription net commercial margin (32,96%) is 3,80 percentage points higher than Wholesale (29,16%)**.

### Phase 4: R5 Million Strategic Capital Allocation Model
* Deploying R5 million into **Subscription Expansion** yields **R5 768 000,00 in net profit** with a **0,87-year payback (10,4 months)**, outperforming Wholesale Expansion (**R4 082 400,00 net profit**, **1,22-year payback**).
* Automated direct debit collection in Subscription eliminates working capital lockups and DSO risks.

---

## Repository Structure & Deliverables Index

```text
Baboile_Sizwe_Capstone/
│
├── 01_ERD/
│   └── 01_ERD_documentation.md   ← Entity Relationship Diagram & Schema Specification
│
├── 02_analysis.sql              ← Consolidated SQL query script (Phases 1-4)
├── 03_analysis.ipynb            ← Executed Databricks / PySpark Jupyter Notebook
├── 04_model.xlsx                ← Multi-tab Financial Model & Capital Allocation ROI
├── 05_pack.pbix                 ← Supporting Power BI Executive Dashboard
├── 06_board_paper.docx          ← Formal Board Memorandum (Word document)
├── 06_board_paper.pdf           ← Formal Board Memorandum (PDF document)
├── 07_presentation.pdf          ← 15-Minute Panel Presentation Pitch Deck
├── 07_speaker_notes.docx        ← Spoken Presentation Script for Online Delivery
├── 07_speaker_notes.pdf         ← Spoken Presentation Script (PDF format)
└── README.md                    ← Repository Documentation & Overview
```

---

## Technical Environment

* **Databricks SQL & PySpark**: High-volume transaction analysis and control total reconciliation.
* **Microsoft Excel**: Multi-tab financial scenario model (`04_model.xlsx`).
* **Microsoft Word & Power BI**: Executive reporting and interactive dashboards.
* **Python 3.12**: Openpyxl, PySpark, ReportLab.

---

## Author

* **Author:** Keketso Ashley Baboile
* **Course:** Witle Academy Data Analytics Capstone
* **Company:** Sizwe Coffee (Pty) Ltd
* **Date:** December 2026

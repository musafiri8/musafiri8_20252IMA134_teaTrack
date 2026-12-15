# teaTrack  Rwanda Tea Cooperative Harvest & Payment Tracker

**Student:** MUSAFIRI Arnold  
**Student ID:** 20252IMA134  
**Course:** INSY 8311  Database Development with PL/SQL  
**Instructor:** Eric Maniraguha  
**Semester:** Academic Year 2026-2027, Semester I  
**GitHub:** https://github.com/musafiri8/musafiri8_20252IMA134_teaTrack

## 1. Problem Statement

Smallholder tea cooperatives in Rwanda collect green leaf daily from hundreds of farmers, but weighing, quality grading, and payment reconciliation are largely paper-based. This causes delayed and disputed payments, no audit trail, and weak visibility for cooperative managers.

## 2. Objectives

**Main objective:**  
Build an Oracle database with PL/SQL that records tea deliveries, computes quality-adjusted payments, and enforces payment rules.

**Specific objectives:**
1. Design a 3NF relational schema for farmers, sheds, deliveries, grades, payments, and audit logs.
2. Implement PL/SQL procedures, functions, cursors, and packages to record deliveries and compute payments.
3. Enforce business rules with triggers (no double payment, no invalid weight, full audit trail).
4. Deliver an interactive dashboard (Power BI) and a clerk UI (Streamlit) connected to the live Oracle database.

## 3. Data Source

- **Dataset:** [Name of dataset]
- **Link:** [Kaggle / HDX / World Bank URL]
- **Size:** ~500+ records
- **Licence:** [e.g., CC BY 4.0  educational use permitted]
- **PII:** None  farmer identities anonymized to IDs (F001, F002, ...)

See data/README.md for details and sample rows.

## 4. Innovation

- **Analytics dashboard:** Power BI dashboard on live Oracle data (deliveries by shed/season, payment status, top farmers).
- **User interface:** Streamlit clerk app that calls PL/SQL procedures to record deliveries and view payment status.

Business rules stay in PL/SQL; the tools only display or trigger.

## 5. Planned Tables (3NF)

| Table | Purpose |
|---|---|
| COOPERATIVE | Cooperative master data |
| SHED | Collection sheds per cooperative |
| FARMER | Farmer master (anonymized IDs) |
| DELIVERY | Daily green-leaf deliveries |
| GRADE_RATE | Price per kg by grade (effective-dated) |
| PAYMENT_BATCH | Payment periods |
| PAYMENT | Per-farmer payment lines |
| AUDIT_LOG | Trigger-driven audit trail |

## 6. Planned PL/SQL Features

- **Procedures:** record_delivery, compute_farmer_payment, create_payment_batch
- **Functions:** fn_quality_adjust, fn_farmer_balance
- **Cursors:** iterate deliveries per farmer per period to build payment lines
- **Packages:** pkg_tea_ops, pkg_audit
- **Triggers:** block invalid weight/future date; block double payment; write to AUDIT_LOG
- **Exceptions:** e_invalid_grade, e_double_payment with RAISE_APPLICATION_ERROR

## 7. Repository Structure

teaTrack/
 README.md
 docs/
    research/research_log.md
    proposal/proposal.pdf
    presentation/phase0_slides.pdf
 data/
    raw/
    README.md
 innovation/
     README.md

## 8. References (APA)

1. Muthuri, S. et al. (2021). *Digital tools and smallholder tea value chains in East Africa.* Journal of Agribusiness in Developing and Emerging Economies.
2. National Institute of Statistics of Rwanda. (2023). *Agricultural Household Survey Report.*
3. Rwanda Agriculture and Animal Resources Development Board. (2022). *Tea sector performance report.*
4. KTDA. (2023). *Green leaf delivery and payment system.*
5. World Bank. (2023). *Rwanda tea sector dataset.*
6. Oracle. (2024). *PL/SQL Language Reference, 19c/23c.*

*Phase 0  Capstone Project, INSY 8311*

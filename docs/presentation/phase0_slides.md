# Slide 1  Title
Rwanda Tea Cooperative Harvest & Payment Tracker (teaTrack)
MUSAFIRI Arnold  20252IMA134
INSY 8311  Database Development with PL/SQL
Instructor: Eric Maniraguha
GitHub: https://github.com/musafiri8/musafiri8_20252IMA134_teaTrack

# Slide 2  Background & Problem
- Smallholder tea = key cash crop in Rwanda
- Hundreds of farmers deliver daily to cooperative sheds
- Paper-based weighing, grading, and payment
- Result: delayed payments, disputes, no audit trail

# Slide 3  Motivation
- Rural income depends on timely, correct payment
- Real PL/SQL challenge: transactions, rules, audit
- Opportunity for a live dashboard + clerk app

# Slide 4  Objectives
Main: Build an Oracle DB + PL/SQL payment tracker
Specific:
1. 3NF schema (farmers, sheds, deliveries, payments, audit)
2. PL/SQL procedures, functions, cursors, packages
3. Triggers enforcing business rules + audit trail
4. Power BI dashboard + Streamlit clerk app

# Slide 5  Research & Gaps
- KTDA-style systems automate weighing + grading (proprietary)
- Academic work shows digital records improve payment timeliness
- Gap: no open, local cooperative-level DB with quality-adjusted payments + audit

# Slide 6  Data Source
- Dataset: World Bank  Agriculture and Rural Development: Rwanda
- Link: https://data.worldbank.org/country/rwanda
- Size: 1,653 rows, 33 indicators, years 1960-2025
- Licence: CC BY 4.0
- Sample rows: (show 3 rows from data/README.md)

# Slide 7  Solution & Innovation
- Oracle PDB + PL/SQL for rules
- Power BI dashboard (deliveries, payments, top farmers)
- Streamlit clerk app calls record_delivery and compute_farmer_payment

# Slide 8  Planned Database (ERD)
- COOPERATIVE -> SHED -> FARMER -> DELIVERY
- GRADE_RATE -> DELIVERY
- PAYMENT_BATCH -> PAYMENT -> FARMER
- AUDIT_LOG (trigger-driven)
(Insert ERD sketch)

# Slide 9  PL/SQL Approach (say WHERE)
- Procedure record_delivery  validates weight, inserts delivery
- Function fn_quality_adjust  applies grade rate
- Cursor  builds payment lines per farmer per period
- Package pkg_tea_ops  bundles delivery + payment logic
- Trigger  blocks double payment in same period; writes to AUDIT_LOG
- Exception e_double_payment  raised with RAISE_APPLICATION_ERROR

# Slide 10  Expected Results
- Live demo: record delivery -> compute payment -> dashboard updates
- Audit log shows every payment change
- 3NF schema + data dictionary in repo

# Slide 11  Future Improvements & Limitations
- Limitations: synthetic/anonymized delivery records, single cooperative context
- Future: SMS notifications, mobile money integration, multi-cooperative

# Slide 12  References (APA)
1. Muthuri et al. (2021)
2. NISR (2023)
3. RAB (2022)
4. KTDA (2023)
5. World Bank (2023)
6. Oracle (2024)

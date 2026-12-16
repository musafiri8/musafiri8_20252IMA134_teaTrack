# Innovation  teaTrack

## Option
**User Interface (Clerk App)** + **Analytics Dashboard**  2 of the 5 options from the brief.

## Tools
- **Streamlit** (Python web app)  live clerk app that calls the PL/SQL procedures directly
- **Oracle Database 26ai Free** (PDB AR_PDB_20252IMA134)  source of truth; business rules stay in PL/SQL

## What the app does
- **Record Delivery tab:** form calls ecord_delivery procedure. Validations + audit logging run in PL/SQL (triggers). Also displays n_quality_adjust(weight, grade) result.
- **Payments tab:** lists payments for batch B001 from the PAYMENT table, calls n_farmer_balance for a selected farmer.
- **Dashboard tab:** live KPIs (total deliveries, total kg, payment lines, audit entries), bar chart by grade, recent audit log entries.

## How to run
1. Ensure Oracle PDB AR_PDB_20252IMA134 is open and 	eatrack_user exists (Phase III done).
2. Install dependencies:
   pip install -r innovation/requirements.txt
3. From the repo root:
   streamlit run innovation/app.py
4. Browser opens at http://localhost:8501

## Rules compliance
- **Live connection** to Oracle PDB AR_PDB_20252IMA134 (thin mode via oracledb, no static mock-ups).
- **Business rules in PL/SQL:** ecord_delivery procedure enforces weight/date/grade checks; triggers write to AUDIT_LOG; n_quality_adjust and n_farmer_balance are PL/SQL functions called from the app.
- Demonstrable live in the final presentation.

## Screenshots
- streamlit_record_delivery.png  Record Delivery tab with success message
- streamlit_payments.png  Payments tab with B001 batch
- streamlit_dashboard.png  Dashboard tab with KPIs + grade chart
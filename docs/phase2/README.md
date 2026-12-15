# Phase II  Data Sourcing and Normalization

## 1. Data Sources
- **Real dataset:** World Bank  Agriculture and Rural Development: Rwanda (data/raw/agriculture-and-rural-development_rwa.csv, 1,653 rows, CC BY 4.0).
- **Synthetic delivery sample:** data/processed/delivery_sample.csv  500 realistic delivery rows generated to populate farmer/shed/delivery tables (since the World Bank dataset contains country-level indicators only, as documented in the research log gap #5).

## 2. 3NF Normalization Proof
- **1NF:** All attributes are atomic; no repeating groups; each table has a primary key.
- **2NF:** All non-key attributes depend on the whole primary key (all PKs are single-column surrogate keys, so partial dependency is impossible).
- **3NF:** No transitive dependencies:
  - Shed details (location, cooperative_id) are stored only in SHED, referenced by FARMER.shed_id.
  - Grade rates (ate_per_kg, effective_date) are stored only in GRADE_RATE, referenced by DELIVERY.grade.
  - Payment totals are stored only in PAYMENT, referenced by PAYMENT_BATCH.batch_id.

## 3. Files
- docs/phase2/data_dictionary.md  full column reference
- docs/phase2/erd.puml / erd.png  Entity Relationship Diagram
- data/schema/schema_design.sql  CREATE TABLE draft
- data/processed/delivery_sample.csv  500 synthetic delivery records

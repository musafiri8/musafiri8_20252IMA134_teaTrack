# Phase IV  Tables and Data Loading

## Tables Created (3NF)
- COOPERATIVE, SHED, FARMER, GRADE_RATE, DELIVERY, PAYMENT_BATCH, PAYMENT, AUDIT_LOG

## Scripts
- database/create_tables.sql  CREATE TABLE statements with PKs, FKs, constraints
- database/seed_reference_data.sql  2 cooperatives, 5 sheds, 3 grade rates
- database/seed_farmers.sql  50 anonymized farmers (F001F050)
- database/load_deliveries.sql  500 synthetic delivery records
- database/validate_phase4.sql  row counts, constraint checks, grade distribution

## Expected Row Counts
| Table | Rows |
|---|---|
| COOPERATIVE | 2 |
| SHED | 5 |
| FARMER | 50 |
| GRADE_RATE | 3 |
| DELIVERY | 500 |
| PAYMENT_BATCH | 0 |
| PAYMENT | 0 |
| AUDIT_LOG | 0 |

## How to Run (in SQL*Plus as teatrack_user)
1. Connect: sqlplus teatrack_user/TeaTrack_User_2026@localhost:1521/AR_PDB_20252IMA134
2. @database/create_tables.sql
3. @database/seed_reference_data.sql
4. @database/seed_farmers.sql
5. @database/load_deliveries.sql
6. @database/validate_phase4.sql

## Screenshots (to add)
- 	ables_created.png  DESC / USER_TABLES output
- ow_counts.png  validate_phase4.sql output

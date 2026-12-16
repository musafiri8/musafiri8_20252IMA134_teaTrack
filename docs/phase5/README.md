# Phase V  PL/SQL Development

## Objects Delivered
- **Functions:** fn_quality_adjust, fn_farmer_balance
- **Procedures:** record_delivery, compute_farmer_payment, create_payment_batch
- **Package:** pkg_tea_ops (spec + body)
- **Cursors:** used inside compute_farmer_payment and create_payment_batch
- **Exceptions:** NO_DATA_FOUND, DUP_VAL_ON_INDEX + RAISE_APPLICATION_ERROR(-20001..20005)

## Scripts
- database/plsql_functions.sql
- database/plsql_procedures.sql
- database/plsql_package_spec.sql
- database/plsql_package_body.sql
- database/plsql_test.sql

## How to Run (SQL*Plus as teatrack_user)
1. @C:\Users\PARADOX\teaTrack\database\plsql_functions.sql
2. @C:\Users\PARADOX\teaTrack\database\plsql_procedures.sql
3. @C:\Users\PARADOX\teaTrack\database\plsql_package_spec.sql
4. @C:\Users\PARADOX\teaTrack\database\plsql_package_body.sql
5. @C:\Users\PARADOX\teaTrack\database\plsql_test.sql

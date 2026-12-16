# Phase VI  Advanced Programming and Auditing

## Delivered Objects
### Triggers
- trg_delivery_validate  validates weight > 0, no future date, grade in A/B/C
- trg_delivery_audit  logs DELIVERY INSERT/UPDATE/DELETE into AUDIT_LOG
- trg_payment_audit  logs PAYMENT INSERT/UPDATE/DELETE into AUDIT_LOG
- trg_block_double_payment  prevents duplicate payment for same farmer in same batch
- trg_restrict_delivery_window  blocks delivery older than 30 days

### Package
- pkg_audit  log_action procedure using PRAGMA AUTONOMOUS_TRANSACTION

### Test Script
- database/plsql_triggers_test.sql  inserts valid delivery, attempts invalid weight/grade, attempts double payment, shows AUDIT_LOG

## Scripts
- database/plsql_audit_package.sql
- database/plsql_triggers.sql
- database/plsql_triggers_test.sql

## How to Run (SQL*Plus as teatrack_user)
1. @C:\Users\PARADOX\teaTrack\database\plsql_audit_package.sql
2. @C:\Users\PARADOX\teaTrack\database\plsql_triggers.sql
3. @C:\Users\PARADOX\teaTrack\database\plsql_triggers_test.sql
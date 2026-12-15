# Phase I  Business Process Modeling

## Process Modeled
Green leaf delivery, quality grading, payment batching, and farmer payment for a tea cooperative.

## Swimlanes (Actors / Systems)
- **Farmer:** delivers green leaf, receives payment
- **Shed Clerk:** weighs leaf, assigns grade, records delivery
- **System (Oracle DB / PL/SQL):** validates weight/grade/date, computes payments, prevents double payment, writes audit logs
- **Cooperative Manager:** creates and reviews payment batch
- **Manager / Cashier:** approves, disburses payment, marks as PAID

## PL/SQL Touchpoints in the Process
- record_delivery (Procedure)  validates weight and inserts delivery
- fn_quality_adjust (Function)  applies grade rate
- Cursor  iterates deliveries per farmer per period
- Trigger  blocks double payment in same period
- AUDIT_LOG  written on delivery and payment events
- Exceptions  e_invalid_grade, e_double_payment

## Files
- business_process.puml  PlantUML source
- business_process.png  rendered swimlane diagram

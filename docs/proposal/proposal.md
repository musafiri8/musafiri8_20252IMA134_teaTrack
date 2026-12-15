# Rwanda Tea Cooperative Harvest & Payment Tracker

**Student:** MUSAFIRI Arnold  20252IMA134  
**Course:** INSY 8311  Database Development with PL/SQL  
**Instructor:** Eric Maniraguha  
**GitHub:** https://github.com/musafiri8/musafiri8_20252IMA134_teaTrack

## Problem Statement

Smallholder tea cooperatives in Rwanda collect green leaf daily from hundreds of farmers, but weighing, quality grading, and payment reconciliation are largely paper-based. This causes delayed and disputed payments, no audit trail, and weak visibility for cooperative managers.

## Proposed Solution

An Oracle database (PDB) with PL/SQL that records deliveries, applies quality-adjusted pricing, batches payments, and enforces business rules via triggers and packages. Managers use a live dashboard to monitor deliveries and payments.

## Data Source

World Bank Open Data  Agriculture and Rural Development: Rwanda (https://data.worldbank.org/country/rwanda). 1,653 rows, 33 indicators, years 19602025, CC BY 4.0. Farmer identities anonymized to IDs. Sample records in data/README.md.

## Planned Tables (3NF, draft)

- COOPERATIVE (cooperative_id, name, district)
- SHED (shed_id, location, cooperative_id)
- FARMER (farmer_id, name_code, shed_id, join_date)
- DELIVERY (delivery_id, farmer_id, shed_id, delivery_date, weight_kg, grade)
- GRADE_RATE (grade, rate_per_kg, effective_date)
- PAYMENT_BATCH (batch_id, period_start, period_end, status)
- PAYMENT (payment_id, batch_id, farmer_id, gross_amount, deductions, net_amount)
- AUDIT_LOG (audit_id, table_name, action, user_name, action_time, old_value, new_value)

## Planned PL/SQL Features

- **Procedures:** record_delivery, compute_farmer_payment, create_payment_batch
- **Functions:** fn_quality_adjust(weight, grade), fn_farmer_balance(farmer_id)
- **Cursors:** iterate deliveries per farmer per period to build payment lines
- **Packages:** pkg_tea_ops (delivery + payment logic), pkg_audit
- **Triggers:** block delivery with weight <= 0 or future date; auto-write to AUDIT_LOG on payment update; prevent double payment in same period
- **Exceptions:** custom e_invalid_grade, e_double_payment with RAISE_APPLICATION_ERROR

## Innovation

- **Power BI dashboard** on live Oracle data: deliveries by shed/season, payment status, top farmers.
- **Streamlit (Python) clerk app** that calls PL/SQL procedures to record deliveries and view payment status.
- Business rules remain in PL/SQL; the tools only display or trigger.

## References (APA)

1. Muthuri, S. et al. (2021). *Digital tools and smallholder tea value chains in East Africa.* Journal of Agribusiness in Developing and Emerging Economies.
2. National Institute of Statistics of Rwanda. (2023). *Agricultural Household Survey Report.*
3. Rwanda Agriculture and Animal Resources Development Board. (2022). *Tea sector performance report.*
4. KTDA. (2023). *Green leaf delivery and payment system.*
5. World Bank. (2023). *Rwanda tea sector dataset.*
6. Oracle. (2024). *PL/SQL Language Reference, 19c/23c.*

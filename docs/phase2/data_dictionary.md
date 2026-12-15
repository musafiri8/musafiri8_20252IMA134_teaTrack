# Data Dictionary  teaTrack (Phase II)

## 1. COOPERATIVE
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| cooperative_id | VARCHAR2(10) | No | PK | Unique cooperative ID (e.g., C01) |
| name | VARCHAR2(100) | No | | Cooperative name |
| district | VARCHAR2(50) | No | | District in Rwanda |

## 2. SHED
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| shed_id | VARCHAR2(10) | No | PK | Unique collection shed ID (e.g., S01) |
| location | VARCHAR2(100) | No | | Shed location description |
| cooperative_id | VARCHAR2(10) | No | FK -> COOPERATIVE | Owning cooperative |

## 3. FARMER
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| farmer_id | VARCHAR2(10) | No | PK | Anonymized farmer ID (e.g., F001) |
| name_code | VARCHAR2(20) | No | | Anonymized code/initials |
| shed_id | VARCHAR2(10) | No | FK -> SHED | Assigned collection shed |
| join_date | DATE | No | | Date joined cooperative |

## 4. GRADE_RATE
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| grade | VARCHAR2(2) | No | PK | Quality grade (A, B, C) |
| rate_per_kg | NUMBER(10,2) | No | | Payment rate per kg (RWF) |
| effective_date | DATE | No | | Date rate became effective |

## 5. DELIVERY
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| delivery_id | VARCHAR2(10) | No | PK | Unique delivery ID (e.g., D0001) |
| farmer_id | VARCHAR2(10) | No | FK -> FARMER | Farmer who delivered |
| shed_id | VARCHAR2(10) | No | FK -> SHED | Shed where delivered |
| delivery_date | DATE | No | | Date of delivery |
| weight_kg | NUMBER(8,2) | No | | Green leaf weight in kg (>0) |
| grade | VARCHAR2(2) | No | FK -> GRADE_RATE | Assigned quality grade |

## 6. PAYMENT_BATCH
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| batch_id | VARCHAR2(10) | No | PK | Payment batch ID |
| period_start | DATE | No | | Start date of payment period |
| period_end | DATE | No | | End date of payment period |
| status | VARCHAR2(20) | No | | OPEN / APPROVED / PAID |

## 7. PAYMENT
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| payment_id | VARCHAR2(10) | No | PK | Payment line ID |
| batch_id | VARCHAR2(10) | No | FK -> PAYMENT_BATCH | Payment batch |
| farmer_id | VARCHAR2(10) | No | FK -> FARMER | Paid farmer |
| gross_amount | NUMBER(12,2) | No | | Total before deductions |
| deductions | NUMBER(12,2) | No | | Charges/deductions |
| net_amount | NUMBER(12,2) | No | | Final amount paid |

## 8. AUDIT_LOG
| Column | Type | Null? | Key | Description |
|---|---|---|---|---|
| audit_id | NUMBER | No | PK | Auto-generated audit ID |
| table_name | VARCHAR2(50) | No | | Affected table |
| action | VARCHAR2(20) | No | | INSERT / UPDATE / DELETE |
| user_name | VARCHAR2(50) | No | | DB user who performed action |
| action_time | TIMESTAMP | No | | When action occurred |
| old_value | VARCHAR2(4000) | Yes | | Previous values (JSON/string) |
| new_value | VARCHAR2(4000) | Yes | | New values (JSON/string) |

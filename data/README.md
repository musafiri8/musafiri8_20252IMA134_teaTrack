# Data  teaTrack

## Source
- **Dataset name:** [e.g., Rwanda Tea Production Dataset]
- **Link:** [Kaggle / HDX / World Bank URL]
- **Downloaded:** 13 Nov 2026
- **Licence:** [e.g., CC BY 4.0  educational use permitted]
- **Size:** ~[N] records, [M] columns

## Files
| File | Description |
|---|---|
| raw/[filename].csv | Original dataset (untouched) |

## Columns
| Column | Type | Description |
|---|---|---|
| farmer_id | string | Anonymized farmer ID (e.g., F001) |
| shed_id | string | Collection shed ID |
| delivery_date | date | Date of delivery |
| weight_kg | decimal | Green leaf weight in kg |
| grade | string | Quality grade (A, B, C) |

## Sample Rows (3-5)
farmer_id,shed_id,delivery_date,weight_kg,grade
F001,S01,2024-01-15,42.5,A
F002,S01,2024-01-15,38.0,B
F003,S02,2024-01-16,51.2,A

## Privacy
- No personal information that identifies real people.
- Farmer names replaced with IDs.

## Planned Use
- Phase II: normalize into 3NF tables (FARMER, SHED, DELIVERY, GRADE_RATE, ...).
- Phase IV: load into Oracle PDB via SQL*Loader or INSERT scripts.

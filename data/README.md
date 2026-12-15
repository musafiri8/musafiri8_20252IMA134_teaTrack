# Data  teaTrack

## Source
- **Dataset name:** Agriculture and Rural Development  Rwanda
- **Publisher:** World Bank Open Data
- **Link:** https://data.worldbank.org/country/rwanda (Agriculture & Rural Development indicators)
- **Downloaded:** 15 Dec 2026
- **Licence:** CC BY 4.0  World Bank Open Data (educational use permitted)
- **Size:** 1,653 rows (1,652 data rows + 1 header), ~137 KB
- **Year range:** 1960  2025
- **Indicators:** 33 (fertilizer use, arable land, cereal production, rural population, employment in agriculture, etc.)

## Files
| File | Description |
|---|---|
| raw/agriculture-and-rural-development_rwa.csv | Original World Bank dataset (untouched) |

## Columns
| Column | Type | Description |
|---|---|---|
| Country Name | string | Always "Rwanda" |
| Country ISO3 | string | Always "RWA" |
| Year | integer | 1960  2025 |
| Indicator Name | string | Full indicator description |
| Indicator Code | string | World Bank code (e.g., AG.CON.FERT.ZS) |
| Value | decimal | Numeric value for that year/indicator |

## Sample Rows (5)
Country Name,Country ISO3,Year,Indicator Name,Indicator Code,Value
Rwanda,RWA,2024,Fertilizer consumption (kilograms per hectare of arable land),AG.CON.FERT.ZS,31.7415938156498
Rwanda,RWA,2023,Fertilizer consumption (kilograms per hectare of arable land),AG.CON.FERT.ZS,32.914362176628
Rwanda,RWA,2022,Fertilizer consumption (kilograms per hectare of arable land),AG.CON.FERT.ZS,31.4828119086935
Rwanda,RWA,2021,Fertilizer consumption (kilograms per hectare of arable land),AG.CON.FERT.ZS,25.0669568474591

## Privacy
- No personal information that identifies real people.
- Country-level aggregate data only  no farmer-level identities.

## Planned Use
- **Phase II:** this dataset provides the real agricultural context (arable land, fertilizer, rural population, production indices). Normalize into COUNTRY_INDICATOR / INDICATOR reference tables.
- **Phase II (extended):** because the World Bank data has no farmer-level delivery records (a gap documented in research_log.md #5), we will generate ~500 realistic synthetic delivery records (Farmer_ID = F001, Shed_ID = S01, grade A/B/C, weight in kg) derived from the real cooperative context. These are clearly marked as synthetic and loaded into the DELIVERY table.
- **Phase IV:** load into Oracle PDB via SQL*Loader or INSERT scripts.

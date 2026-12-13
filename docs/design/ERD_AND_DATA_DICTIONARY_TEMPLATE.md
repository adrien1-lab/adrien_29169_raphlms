# Database Design — ERD and Data Dictionary

## Modelling note
This is a design worksheet, not a claim that these tables already exist. Final entities and attributes must be mapped to the actual Season C CSV headers and official metadata before DDL is executed.

## Candidate logical entities
- Geography: geographic codes and names at the levels actually present in the source.
- Farmer / holding: farmer or holding identifiers, if supplied and permitted.
- Plot: plot identifier and its relationship to a holding, if supplied.
- Crop: crop code and crop description.
- Season: survey season / reference period.
- Production observation: measured production attributes linked to the relevant dimensions.
- Loss observation: only if the dataset provides a defensible loss measure or a separate verified loss source is available.
- Alert: calculated exception, threshold, date and review status.

## Relationship guide
A geography may contain many holdings. A holding may contain many plots. A plot may have multiple crop observations over seasons. Production observations reference the applicable plot/crop/season/geography keys. Alerts reference the observation that generated them.

Do not create farmer, plot or loss tables if the actual source does not provide suitable identifiers or attributes. Document any surrogate-key strategy.

## Mermaid conceptual ERD (adapt after profiling)
```mermaid
erDiagram
    GEOGRAPHY ||--o{ HOLDING : contains
    HOLDING ||--o{ PLOT : owns_or_uses
    PLOT ||--o{ PRODUCTION_OBSERVATION : records
    CROP ||--o{ PRODUCTION_OBSERVATION : describes
    SEASON ||--o{ PRODUCTION_OBSERVATION : belongs_to
    PRODUCTION_OBSERVATION ||--o{ ALERT : may_generate
```

## Data dictionary template
| Table | Column | Oracle type | PK/FK | Null? | Source field | Definition / rule |
|---|---|---|---|---|---|---|
| [table] | [column] | [type] | [key] | [Y/N] | [CSV header] | [metadata definition] |

## Normalization checklist
- 1NF: each column contains one atomic value; no repeating groups.
- 2NF: every non-key attribute depends on the whole candidate key.
- 3NF: non-key attributes depend on the key, not on other non-key attributes.
- Use lookup/reference tables for repeated code values where justified.
- Define PK, FK, UNIQUE, NOT NULL and CHECK constraints.
- Record the source-to-target mapping and rejected-row rules.

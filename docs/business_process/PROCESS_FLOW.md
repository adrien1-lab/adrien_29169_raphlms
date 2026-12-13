# RAPHLMS Business Process

## Actors
1. Data provider / enumerator
2. Database administrator
3. Data analyst
4. Agricultural monitoring officer

## Process
1. Obtain the approved agricultural survey file and metadata.
2. Preserve the original source file in the raw-data area.
3. Inspect headers, data types, missing values, duplicates and code lists.
4. Load the source into a staging area without silently changing source values.
5. Validate and transform records according to documented rules.
6. Load accepted records into normalized Oracle tables.
7. Execute PL/SQL calculations using verified source fields and units.
8. Compare indicators by crop, season and geography where those dimensions exist.
9. Create an alert when a documented threshold is exceeded.
10. Analyst reviews the flagged record and records a follow-up decision.

## Mermaid flowchart
```mermaid
flowchart TD
    A([Start]) --> B[Obtain survey CSV and metadata]
    B --> C[Preserve raw source file]
    C --> D[Profile headers and data quality]
    D --> E[Load to staging]
    E --> F{Validation passed?}
    F -- No --> G[Record issue and correct mapping]
    G --> D
    F -- Yes --> H[Load normalized Oracle tables]
    H --> I[Run PL/SQL calculations]
    I --> J{Threshold exceeded?}
    J -- No --> K[Include in monitoring reports]
    J -- Yes --> L[Create high-value alert]
    L --> M[Analyst reviews alert]
    K --> N([End / periodic review])
    M --> N
```

## Business rules to document
- Exact definition of each quantity used in a loss calculation.
- Unit of measure and any conversion rule.
- Threshold value and why it was selected.
- Treatment of NULL, zero and negative quantities.
- Duplicate handling and rejected-row logging.
- User roles permitted to insert, update and delete records.

## BPMN / swimlane
Use the flow above to create a swimlane diagram with lanes for Data Provider, DBA, PL/SQL Database and Analyst. Add the actual diagram export to this directory when completed.

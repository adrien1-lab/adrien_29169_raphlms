# RAPHLMS — Group D

**Rwanda Agricultural Production and Post-Harvest Loss Monitoring System**  
**Course:** INSY 8311 — Database Development with PL/SQL  
**Student:** NIYONKURU Adrien | **Student ID:** 29169  
**Group:** D  
**Database:** Oracle Database 21c  
**Project PDB:** `AD_PDB_29169`  
**Schema:** `RAPHLMS_29169`  
**Service:** `ad_pdb_29169`  
**Listener port:** `1539`

## 1. Project overview
RAPHLMS is designed to organize agricultural production information and support the monitoring of post-harvest losses. It aims to calculate clearly defined loss indicators, compare results across relevant crops and locations, and flag records that exceed an approved threshold for investigation.

## 2. Problem statement
Production records alone do not provide a clear, consistent way to identify and investigate post-harvest loss patterns. A structured database and repeatable analytical rules can improve data quality, traceability and monitoring.

## 3. Objectives
1. Preserve and inspect the source agricultural survey data.
2. Design a relational database with appropriate keys and constraints.
3. Validate and load data into Oracle.
4. Implement reusable PL/SQL calculations and procedures.
5. Generate and audit high-loss alerts using a documented threshold.
6. Demonstrate useful results through SQL reports and, where implemented, an Oracle-connected interface.

## 4. Dataset
**Source:** Rwanda Seasonal Agricultural Survey 2024, Season C crop-production dataset.  
**Local file previously identified:** `sas_2024_seasonC_production.csv`  
**Previously inspected record count:** 1,949 records.

Before reporting the number of columns or importing the file, verify the exact local CSV version and its header. Keep the original file unchanged in `data/raw/`. Do not commit confidential or restricted microdata to a public repository unless its licence and terms explicitly permit redistribution.

## 5. Repository structure
```text
RAPHLMS/
├── README.md
├── data/
│   ├── raw/                 # Original source file; do not edit
│   └── processed/           # Cleaned/derived files; document transformations
├── database/
│   ├── setup/               # Connection and environment checks
│   ├── ddl/                 # CREATE / ALTER statements
│   └── dml/                 # INSERT / UPDATE / MERGE and validation queries
├── plsql/
│   ├── functions/           # Stored functions
│   ├── procedures/          # Stored procedures
│   ├── packages/            # Package specifications and bodies
│   └── triggers/            # Database triggers and audit logic
├── docs/
│   ├── proposal/             # Project charter and scope
│   ├── research/             # Literature and source notes
│   ├── business_process/     # BPMN / process description
│   └── design/               # ERD, data dictionary, normalization
├── analytics/                # SQL analytics and reports
├── innovation/               # Application/dashboard source and setup notes
├── tests/                    # Repeatable test scripts and expected outcomes
├── trace/                    # Test evidence / execution logs (remove secrets)
└── screenshots/              # Genuine screenshots from the working system
```

## 6. Execution order
1. Run `database/setup/00_session_check.sql` as `RAPHLMS_29169`.
2. Review existing objects before creating anything.
3. Confirm the CSV headers and map them to the approved data model.
4. Create tables in dependency order using scripts in `database/ddl/`.
5. Load and validate data using scripts in `database/dml/`.
6. Compile functions, procedures and packages.
7. Compile triggers only after their target tables and audit tables exist.
8. Run tests and save genuine output/screenshots.
9. Update this README with actual object names, row counts and test results.

## 7. Current implementation status
Update this table only after running the relevant scripts.

| Component | Status | Evidence |
|---|---|---|
| Oracle PDB/schema connection | Previously confirmed | Run session check again |
| Raw dataset | Identified | Local CSV and source citation |
| Staging table and import | To verify | Row-count query / SQL*Loader log |
| Normalized tables and constraints | To verify | DDL and USER_TABLES |
| PL/SQL functions/procedures | To verify | USER_OBJECTS and execution output |
| Holiday restriction and audit | To verify | Trigger test and audit rows |
| Analytics/dashboard | To verify | Live query or Oracle-connected application |

## 8. Important design rule
Do not assume a field represents post-harvest loss unless the source data dictionary defines it that way. A loss percentage must use a documented numerator and denominator with compatible units:

`Loss percentage = (quantity lost / defined quantity basis) * 100`

The selected threshold must be justified and documented. An alert means a record needs review; it is not proof of misconduct or a confirmed cause of loss.

## 9. References
- National Institute of Statistics of Rwanda (NISR), Rwanda Seasonal Agricultural Survey 2024, Season C Production microdata catalogue.
- AUCA, INSY 8311 Database Development with PL/SQL, Capstone Project Guidance (course handout).

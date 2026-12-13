# Project Charter — RAPHLMS

## Project identification
- Project: Rwanda Agricultural Production and Post-Harvest Loss Monitoring System (RAPHLMS)
- Course: INSY 8311 — Database Development with PL/SQL
- Student: NIYONKURU Adrien
- Student ID: 29169
- Group: D

## Background
Agricultural production information is valuable for planning, but monitoring post-harvest loss requires consistent definitions, reliable data storage and repeatable analysis. RAPHLMS proposes a relational database and PL/SQL-based monitoring workflow.

## Problem statement
There is a need for a structured system to organize agricultural production records, calculate valid loss indicators where the source data supports them, compare patterns across crops and locations, and flag unusually high values for investigation.

## General objective
To design and implement an Oracle-based system that supports structured agricultural production data management and post-harvest loss monitoring.

## Specific objectives
1. Study the selected agricultural dataset and its metadata.
2. Model the business process and relational data structure.
3. Implement database tables, keys, constraints and data validation.
4. Load and verify source data.
5. Develop PL/SQL functions and procedures for defined calculations.
6. Implement required database controls, triggers and auditing.
7. Produce analytical outputs and demonstrate the system.

## Scope
The initial data scope is the Rwanda Seasonal Agricultural Survey 2024 Season C crop-production file. Additional seasons, external integrations and production deployment are future extensions unless actually completed.

## Stakeholders / roles
- Data provider / survey data source
- Database administrator
- Data analyst
- Agricultural monitoring officer / decision-maker

## Assumptions and constraints
- The project uses Oracle Database 21c.
- Project schema: `RAPHLMS_29169`.
- Project PDB: `AD_PDB_29169`.
- Source field meanings must be taken from the official metadata.
- Data redistribution must follow the source licence and access conditions.

## Success criteria
- Database objects compile and constraints behave as designed.
- Loaded row counts reconcile with the source and documented exclusions.
- Calculations use documented definitions and units.
- Triggers and audit behaviour pass repeatable tests.
- Demonstration uses the actual Oracle database, not fabricated screenshots.

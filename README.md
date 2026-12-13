# adrien_29169_raphlms
Rwanda Agricultural Production and Post-Harvest Loss Monitoring System using Oracle Database and PL/SQL.
2. Project Objectives

Store and manage agricultural production data.

Monitor agricultural production and post-harvest loss indicators.

Apply database rules using PL/SQL.

Generate alerts when configured conditions are met.

Maintain audit records of relevant database activities.

Display information through a connected web dashboard.

Support better agricultural data monitoring and decision-making.

3. Technologies Used

Technology

Purpose

Oracle Database 21c

Data storage and management

SQL

Database queries and operations

PL/SQL

Business rules, procedures, functions and triggers

Python

Dashboard application development

Flask

Web application framework

HTML/CSS/JavaScript

Dashboard interface

GitHub

Source code management and project documentation

4. Dataset

The project uses Rwanda Seasonal Agricultural Survey 2024 – Season C crop production data.

Dataset: Season C 2024

Records imported: 1,949

Main agricultural categories include maize, beans and Irish potatoes.

Data is stored in Oracle for processing and analysis.

5. System Architecture

The system follows this general data flow:

Agricultural production data is collected from the dataset.

Data is imported into the Oracle Database.

PL/SQL functions, procedures and triggers apply database rules.

Relevant activities are recorded in audit tables.

Configured conditions generate post-harvest loss alerts.

The Flask dashboard retrieves information from Oracle and presents it to users.

6. Main Database Components

The project includes the following database objects:

RAPHLMS_STG_SEASON_C2024 – agricultural production staging data.

RAPHLMS_ALERTS – generated monitoring alerts.

RAPHLMS_AUDIT_LOG – audit information.

RAPHLMS_TEST_RECORDS – records used for testing database rules.

APP_USER – application user information.

HOLIDAYS – holiday and restricted-day information.

7. PL/SQL Implementation

PL/SQL is used to implement database-level business rules and monitoring operations.

The implementation includes:

Functions for checking restricted dates.

Procedures for recording audit activities.

Triggers for monitoring database operations.

Alert generation and validation logic.

8. Dashboard

The RAPHLMS dashboard is developed using Python and Flask and connects to the Oracle Database.

Its purpose is to provide a user-friendly interface for viewing agricultural production information and monitoring alerts.

The dashboard is designed to make project information accessible without requiring users to execute database queries manually.

9. Project Data and Monitoring Results

During database testing, the following results were recorded:

Monitoring item

Result

Imported dataset records

1,949

Generated alerts

8

Audit entries

8

These figures represent the recorded results from the project's previous database checks.

10. Future Improvements

Add administrator data-entry functionality through the dashboard.

Improve real-time dashboard updates.

Add advanced agricultural data visualizations.

Expand post-harvest loss analysis.

Improve user authentication and access control.

Deploy the dashboard to a production hosting environment.

11. Project Information

Project Name: Rwanda Agricultural Production and Post-Harvest Loss Monitoring System (RAPHLMS)

Student Number: 29169

GitHub Repository: adrien1-lab/adrien_29169_raphlms

Academic Institution: Adventist University of Central Africa (AUCA)

RAPHLMS – Supporting agricultural production monitoring and post-harvest loss analysis in Rwanda

# Data loading and validation

Do not create an import script until the exact CSV header and Oracle target columns have been checked.

Recommended workflow:
1. Keep the original CSV unchanged in `data/raw/` (subject to source licence).
2. Record the file name, source URL, retrieval date, encoding, delimiter and header.
3. Confirm exact column count and names from the local file.
4. Create a staging table whose columns match the approved import mapping.
5. Load with SQL*Loader or SQL Developer Import Data.
6. Reconcile source row count, loaded row count and rejected rows.
7. Validate nulls, duplicate identifiers, code values and numeric ranges.
8. Transform into normalized tables in a transaction.
9. Save the SQL*Loader control file, log and bad-file summary in this directory, excluding sensitive data.

Never state that 1,949 rows were loaded merely because the CSV contains 1,949 records. Confirm the Oracle row count.

# Procedures

Add each procedure as a separate `.sql` file. Recommended naming:
- `pr_load_staging_to_core.sql`
- `pr_refresh_loss_summary.sql`
- `pr_generate_loss_alerts.sql`

Every procedure should document:
- Purpose and input/output parameters
- Tables read and changed
- Validation and exception handling
- COMMIT/ROLLBACK ownership (avoid hidden commits unless justified)
- A reproducible test block and expected output

Do not implement a procedure against guessed table or column names. First confirm the actual schema.

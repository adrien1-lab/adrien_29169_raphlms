-- Read-only inventory. Run before creating tables to avoid duplicates.
SET LINESIZE 220
SELECT table_name, tablespace_name
FROM user_tables
ORDER BY table_name;

SELECT constraint_name, table_name, constraint_type, status
FROM user_constraints
ORDER BY table_name, constraint_name;

SELECT index_name, table_name, uniqueness, status
FROM user_indexes
ORDER BY table_name, index_name;

SELECT sequence_name, min_value, max_value, increment_by, last_number
FROM user_sequences
ORDER BY sequence_name;

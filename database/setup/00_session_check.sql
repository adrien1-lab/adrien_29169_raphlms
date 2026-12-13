-- RAPHLMS | Group D | Student 29169
-- Run while connected as RAPHLMS_29169 to service ad_pdb_29169.
SET LINESIZE 220
SET PAGESIZE 100
SET SERVEROUTPUT ON

PROMPT === SESSION IDENTITY ===
SELECT
  SYS_CONTEXT('USERENV','SESSION_USER') AS SESSION_USER,
  SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS CURRENT_SCHEMA,
  SYS_CONTEXT('USERENV','CON_NAME') AS CONTAINER_NAME,
  SYS_CONTEXT('USERENV','SERVICE_NAME') AS SERVICE_NAME
FROM dual;

PROMPT === USER TABLES ===
SELECT table_name, tablespace_name, num_rows
FROM user_tables
ORDER BY table_name;

PROMPT === ALL PROJECT OBJECTS ===
SELECT object_type, object_name, status
FROM user_objects
ORDER BY object_type, object_name;

PROMPT === INVALID OBJECTS ===
SELECT object_type, object_name, status
FROM user_objects
WHERE status <> 'VALID'
ORDER BY object_type, object_name;

PROMPT === TABLE ROW COUNTS (ACTUAL COUNTS) ===
DECLARE
  v_count NUMBER;
BEGIN
  FOR r IN (SELECT table_name FROM user_tables ORDER BY table_name) LOOP
    EXECUTE IMMEDIATE
      'SELECT COUNT(*) FROM "' || REPLACE(r.table_name, '"', '""') || '"'
      INTO v_count;
    DBMS_OUTPUT.PUT_LINE(RPAD(r.table_name, 40) || ' : ' || v_count);
  END LOOP;
END;
/

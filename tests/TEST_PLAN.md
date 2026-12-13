# RAPHLMS Test Plan

| Test ID | Area | Test | Expected result | Actual result / evidence |
|---|---|---|---|---|
| T01 | Connection | Connect as RAPHLMS_29169 to AD_PDB_29169 | Correct user, PDB and service | Pending |
| T02 | Schema | List user tables and objects | Matches documented design | Pending |
| T03 | Import | Compare source, loaded and rejected counts | Counts reconcile | Pending |
| T04 | Constraints | Insert invalid FK / invalid value | Rejected by constraint | Pending |
| T05 | Function | Test valid loss calculation | Correct percentage | Pending |
| T06 | Function | Test NULL / negative / zero basis | Clear application error | Pending |
| T07 | Trigger | Attempt protected DML when prohibited | DML blocked | Pending |
| T08 | Audit | Inspect audit record after denied DML | DENIED attempt recorded | Pending |
| T09 | Security | Test restricted account privileges | Unauthorized action rejected | Pending |
| T10 | Analytics | Run analytic queries | Results match expected logic | Pending |

Record actual execution date, Oracle user, PDB, script name and screenshot/file reference for every completed test.

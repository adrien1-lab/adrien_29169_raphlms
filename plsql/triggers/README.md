# Triggers and audit

The course requirement discussed for this project includes restricting INSERT, UPDATE and DELETE on protected tables according to the specified weekday / upcoming-month public-holiday rule, and recording allowed and denied attempts.

Before writing a trigger, identify:
1. The exact protected table(s).
2. The course's exact weekday and holiday rule.
3. The HOLIDAYS source table and date column.
4. The audit table columns.
5. How the audit insert survives rollback of the rejected business DML (an autonomous transaction may be appropriate for the audit routine).
6. How to test INSERT, UPDATE and DELETE separately.

Do not attach a trigger to a guessed table. Do not claim audit coverage until both allowed and denied operations have been tested and the audit rows queried.

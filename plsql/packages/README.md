# PL/SQL packages

When the individual routines are stable, group related public routines in a package specification and implementation in a package body.

Suggested future package name: `PKG_RAPHLMS_ANALYTICS`.

Possible public operations (only implement those required by the approved design):
- Calculate a defined loss percentage.
- Refresh a summary.
- Generate threshold alerts.

Keep package specification and package body in separate files and compile the specification first.

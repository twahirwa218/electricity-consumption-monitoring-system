# Phase V – PL/SQL Development

## Project Title
Electricity Consumption and Peak Demand Monitoring System

**Student Name:** Ineza Twahirwa Shemsa  
**Student ID:** 20252SEN351  
**Group:** I

## 1. Project Overview

This project uses Oracle PL/SQL to manage and monitor electricity consumption across different distribution zones.

The system identifies peak-demand periods, calculates electricity consumption statistics, generates alerts when consumption exceeds predefined thresholds, and supports better electricity distribution planning.

The implementation uses the existing database tables developed in Phase IV.

## 2. Design Questions and Answers

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database?

The five procedures solve the following business problems:

1. `PRC_ADD_CONSUMPTION_READING`: Stores new electricity consumption readings.
2. `PRC_GENERATE_PEAK_ALERT`: Generates alerts when electricity consumption exceeds a specified threshold.
3. `PRC_UPDATE_ALERT_STATUS`: Allows system operators to update alert statuses.
4. `PRC_PROCESS_CONSUMPTION_RECORDS`: Processes high-consumption records using an explicit cursor and BULK COLLECT.
5. `PRC_ACCUMULATE_ALERT_COUNT`: Accumulates alert counts using an IN OUT parameter.

The three functions perform the following operations:

1. `FN_AVG_CONSUMPTION_BY_ZONE`: Calculates average electricity consumption for a distribution zone.
2. `FN_PEAK_CONSUMPTION_BY_ZONE`: Identifies the highest electricity consumption recorded in a zone.
3. `FN_VALIDATE_CONSUMPTION`: Checks whether an electricity consumption value is valid.

The package `PKG_ELECTRICITY_MONITOR` groups related average and peak consumption functions and includes a private helper function.

This logic belongs in the database because it improves data consistency, reduces duplication, and allows different applications to use the same business rules.

### Question 2: How will your code keep working if the data type or size of a column changes later?

I use Oracle PL/SQL attributes such as `%TYPE` and `%ROWTYPE`.

These attributes allow variables, parameters, and records to use the data types and structures of existing database columns.

For example:

`V_CONSUMPTION CONSUMPTION_READING.CONSUMPTION%TYPE;`

This reduces errors when database column definitions change.

### Question 3: Which values might change in the future, and how will you avoid writing them directly into the code?

Values that may change include:

- Peak-demand thresholds.
- Distribution zone information.
- Alert statuses.
- Electricity consumption limits.

Changeable values, such as peak-demand thresholds, are supplied through procedure parameters instead of being fixed throughout the code.

This makes the system easier to maintain and update.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

The system handles errors such as:

- ORA-01400: Required value is missing.
- ORA-02291: Referenced record does not exist.
- ORA-00001: Duplicate record.
- ORA-01403: No data found.
- ORA-06502: Invalid value or numeric conversion error.

User-defined application errors are also implemented for invalid consumption values, missing distribution zones, invalid thresholds, and invalid alert counts.

Exception handling provides understandable error messages.

### Question 5: Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

COMMIT should normally be controlled by the program that calls the procedures.

This allows multiple database operations to succeed or fail together.

The project demonstrates SAVEPOINT, ROLLBACK TO SAVEPOINT, and COMMIT to protect data integrity and verify transaction rollback.

### Question 6: What does each window-function result tell you about your business?

The system uses four analytical queries:

1. `RANK()`: Ranks electricity consumption readings within each distribution zone, helping identify readings with the highest demand.
2. `LAG()`: Compares current electricity consumption with previous readings in the same zone.
3. `LEAD()`: Shows the next electricity consumption reading in the same zone.
4. `SUM() OVER()`: Calculates running electricity consumption totals for each distribution zone.

These results support electricity monitoring, demand analysis, and distribution planning.

### Question 7: How will you prove that every object you created compiled without errors?

I use Oracle SQL Developer to compile and test all procedures, functions, and packages.

I verify compilation using:

`SELECT OBJECT_NAME, OBJECT_TYPE, STATUS FROM USER_OBJECTS WHERE OBJECT_TYPE IN ('PROCEDURE', 'FUNCTION', 'PACKAGE', 'PACKAGE BODY') ORDER BY OBJECT_TYPE, OBJECT_NAME;`

All 10 PL/SQL objects were confirmed to have a VALID status.

Screenshots of the compilation results are saved in the screenshots folder.

### Question 8: What naming convention will you use?

The project uses the following naming conventions:

- Procedures: `PRC_`
- Functions: `FN_`
- Packages: `PKG_`
- Explicit cursors: `CUR_`
- Parameters: `P_`
- Local variables: `V_`

Consistent naming makes the code easier to understand, maintain, and debug.

## 3. PL/SQL Components

The project contains:

- 5 stored procedures.
- 3 stored functions.
- 1 PL/SQL package specification and body.
- An explicit cursor with BULK COLLECT.
- 4 analytical queries using window functions.
- Exception handling in the PL/SQL subprograms.
- Transaction management demonstrated using COMMIT, ROLLBACK, and SAVEPOINT.
- IN, OUT, and IN OUT parameter demonstrations.

## 4. Testing Strategy

Procedures and functions are tested using:

1. Normal inputs to verify successful execution.
2. Edge cases to check business-rule boundaries.
3. Invalid inputs to verify exception handling.
4. Expected and actual results to demonstrate correctness.
5. Transaction tests to confirm that rollback restores the original database state.

Test results are documented in `tests/test_results.md`.

Screenshots of execution and compilation evidence are stored in the `screenshots/` folder.

## 5. Conclusion

The PL/SQL implementation improves electricity consumption monitoring by identifying high-demand readings, generating peak-demand alerts, calculating consumption statistics, and providing analytical information for better electricity distribution planning.

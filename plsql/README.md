# Phase V – PL/SQL Development

## Project Title
Electricity Consumption and Peak Demand Monitoring System

## 1. Project Overview

This project uses Oracle PL/SQL to manage and monitor electricity consumption across different distribution zones. The system identifies peak-demand periods, calculates electricity consumption statistics, generates alerts when consumption exceeds predefined thresholds, and supports better electricity distribution planning.

The implementation uses the existing database tables developed in Phase IV.

## 2. Design Questions and Answers

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database?

The procedures will solve the following business problems:

1. Add Electricity Reading: Stores new electricity consumption readings in the database.
2. Generate Peak-Demand Alert: Identifies readings that exceed a specified consumption threshold and creates alerts.
3. Update Alert Status: Allows system operators to update alerts after reviewing them.
4. Process Consumption Records: Processes multiple electricity consumption records efficiently.

The functions will:

1. Calculate Average Consumption: Calculates average electricity consumption for a distribution zone.
2. Calculate Peak Consumption: Identifies the highest electricity consumption recorded for a zone.
3. Validate Consumption: Checks whether a consumption value is valid.
4. Get Zone Consumption: Retrieves electricity consumption information for a particular zone.

This logic belongs in the database because it improves data consistency, reduces duplication, and allows different applications to use the same business rules.

### Question 2: How will your code keep working if the data type or size of a column changes later?

I will use Oracle PL/SQL attributes such as `%TYPE` and `%ROWTYPE`.

These attributes allow variables and parameters to automatically use the data types of existing database columns.

For example:

`v_consumption CONSUMPTION_READING.CONSUMPTION%TYPE;`

This reduces errors when database column definitions change.

### Question 3: Which values might change in the future, and how will you avoid writing them directly into the code?

Values that may change include:

- Peak-demand thresholds.
- Distribution zone information.
- Alert statuses.
- Electricity consumption limits.

The system will receive changeable values, such as peak-demand thresholds, through procedure parameters instead of hardcoding them.

This makes the system easier to maintain and update.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

The system will handle errors such as:

- ORA-01400: Required value is missing.
- ORA-02291: Referenced record does not exist.
- ORA-00001: Duplicate record.
- ORA-01403: No data found.
- ORA-06502: Invalid value or numeric conversion error.

User-defined exceptions will also be implemented for invalid electricity consumption values and missing distribution zones.

Clear error messages will explain what went wrong.

### Question 5: Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

COMMIT should normally be controlled by the program that calls the procedures.

This allows multiple database operations to succeed or fail together.

SAVEPOINT and ROLLBACK will be used where necessary to protect data integrity when an operation fails.

### Question 6: What does each window-function result tell you about your business?

The system will use the following analytical queries:

1. RANK(): Ranks distribution zones according to their electricity consumption. Management can identify zones with the highest demand.
2. LAG(): Compares current electricity consumption with previous readings to identify changes in demand.
3. LEAD(): Compares current readings with upcoming readings to observe changes in consumption.
4. SUM() OVER(): Calculates running electricity consumption totals to monitor usage patterns over time.

These results will support electricity distribution planning and peak-demand monitoring.

### Question 7: How will you prove that every object you created compiled without errors?

I will use Oracle SQL Developer to compile and test all procedures, functions, packages, and other PL/SQL objects.

I will also execute:

`SELECT OBJECT_NAME, OBJECT_TYPE, STATUS FROM USER_OBJECTS WHERE OBJECT_TYPE IN ('PROCEDURE', 'FUNCTION', 'PACKAGE', 'PACKAGE BODY') ORDER BY OBJECT_TYPE, OBJECT_NAME;`

Objects with a VALID status will demonstrate successful compilation.

Screenshots of the execution results will be saved in the screenshots folder.

### Question 8: What naming convention will you use?

The project will use the following naming conventions:

- Procedures: `PRC_`
- Functions: `FN_`
- Packages: `PKG_`
- Explicit cursors: `CUR_`
- Exceptions: `EX_`
- Parameters: `P_`
- Local variables: `V_`

Consistent naming makes the code easier to understand, maintain, and debug.

## 3. PL/SQL Components

The project will implement:

- 3–5 stored procedures.
- 3–5 stored functions.
- One PL/SQL package specification and body.
- One explicit cursor with BULK COLLECT or FORALL.
- 3–5 analytical queries using window functions.
- Exception handling in every subprogram.
- Transaction management using COMMIT, ROLLBACK, and SAVEPOINT where appropriate.

## 4. Testing Strategy

Every procedure and function will be tested using:

1. Normal inputs to verify successful execution.
2. Edge cases to check business-rule boundaries.
3. Invalid inputs to verify exception handling.
4. Expected and actual results to demonstrate correctness.
5. Transaction failure tests to confirm that unsuccessful operations do not leave unwanted changes in the database.

## 5. Conclusion

The PL/SQL implementation will improve electricity consumption monitoring, identify peak-demand periods, generate alerts, and provide useful analytical information for better electricity distribution planning.

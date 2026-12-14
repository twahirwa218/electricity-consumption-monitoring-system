# PHASE VI REPORT
## Electricity Consumption and Peak Demand Monitoring System

**Student ID:** 20252SEN351  
**Student Name:** Ineza Twahirwa Shemsa  
**Group:** I  
**Database User:** INEZA_ADMIN  
**Oracle PDB:** I_20252SEN351_INEZA_ELEC_DB  

---

## 1. Introduction

Phase VI focuses on improving database security, monitoring database activities, controlling data modifications and evaluating SQL performance in the Electricity Consumption and Peak Demand Monitoring System.

The main objectives were to implement and test database triggers, restrict certain database operations, record audit activities, use SQL Trace and TKPROF for performance analysis, test SQL injection protection and verify database access privileges.

## 2. Restricted-Day Function

A PL/SQL function named `IS_RESTRICTED_DAY` was implemented to determine whether a particular date is restricted.

The function checks whether a date falls on a restricted weekday or public holiday.

The function was tested with different dates and returned the appropriate statuses:

- RESTRICTED
- ALLOWED

This function supports the system's data modification control mechanism.

## 3. Database Triggers

Three database triggers were implemented and compiled successfully:

- `TRG_CONSUMPTION_INSERT`
- `TRG_CONSUMPTION_UPDATE`
- `TRG_CONSUMPTION_DELETE`

These triggers control INSERT, UPDATE and DELETE operations on the `CONSUMPTION_READING` table.

When a restricted day is detected, the triggers prevent the operation and display appropriate error messages.

The following errors were tested:

| Operation | Error Code |
|---|---|
| INSERT | ORA-20001 |
| UPDATE | ORA-20002 |
| DELETE | ORA-20003 |

When operations were permitted, the triggers allowed the changes and recorded the activities in the audit log.

## 4. Audit Logging

Audit logging was tested to monitor database activities performed on the `CONSUMPTION_READING` table.

The audit records contain information such as:

- Audit ID
- Database user
- Action time
- Table name
- Operation
- Result
- Details

Testing confirmed that permitted INSERT, UPDATE and DELETE operations were recorded successfully.

The database user recorded during testing was `INEZA_ADMIN`.

Audit logging improves accountability and helps monitor database activities.

## 5. SQL Trace Configuration

SQL Trace was used to monitor two different database transactions.

The following transactions were traced:

**Transaction 1:**
- INSERT transaction.
- Trace identifier: `PHASE6_TXN1`.

**Transaction 2:**
- UPDATE transaction.
- Trace identifier: `PHASE6_TXN2`.

The SQL Trace feature was enabled before each transaction and disabled after the transaction was completed.

The generated trace files were located in the Oracle diagnostic trace directory.

## 6. TKPROF Performance Analysis

The generated trace files were formatted using the TKPROF utility.

Two reports were successfully generated:

- `transaction1.txt`
- `transaction2.txt`

### 6.1 Performance Comparison

| Performance Metric | Transaction 1 | Transaction 2 |
|---|---:|---:|
| Parse Calls | 183 | 99 |
| Execute Calls | 350 | 292 |
| Fetch Calls | 446 | 599 |
| CPU Time (seconds) | 0.26 | 0.31 |
| Elapsed Time (seconds) | 0.27 | 0.57 |
| Disk Reads | 0 | 0 |
| Query (Buffer Gets) | 1051 | 1075 |
| Current Gets | 21 | 12 |
| Rows Processed | 710 | 670 |
| SQL Statements | 123 | 82 |

### 6.2 Performance Observations

Transaction 1 recorded a CPU time of 0.26 seconds and an elapsed time of 0.27 seconds.

Transaction 2 recorded a CPU time of 0.31 seconds and an elapsed time of 0.57 seconds.

Both transactions recorded zero physical disk reads.

Based on these measurements, Transaction 1 had lower CPU and elapsed time than Transaction 2.

However, these statistics represent the overall traced sessions, including internal SQL statements. The transactions performed different operations, so the results are observations rather than a controlled performance comparison.

## 7. SQL Injection Protection Testing

SQL injection protection was tested using a malicious-looking input:

`' OR '1'='1`

The test used a PL/SQL variable in a static SQL statement.

The result was:

```text
Testing SQL Injection Protection
Malicious input: ' OR '1'='1
Matching records: 0
RESULT: Input was treated as data, not executable SQL.

PL/SQL procedure successfully completed.
```

The test demonstrated that the supplied input was treated as a value rather than executable SQL.

Using static SQL and bind variables is an important technique for preventing SQL injection vulnerabilities.

## 8. Database Access Privileges

Database access privileges were inspected using Oracle data dictionary views.

The current database user was:

`INEZA_ADMIN`

The system privilege returned was:

| Username | Privilege | Admin Option |
|---|---|---|
| INEZA_ADMIN | UNLIMITED TABLESPACE | NO |

The object privilege queries returned no rows, indicating that no matching object grants were recorded in those views.

The database user was also tested for access to the project's consumption table.

The query returned:

```text
TOTAL_READINGS
--------------
157251
```

This confirmed that the database user could successfully access the `CONSUMPTION_READING` table.

The current database PDB was verified as:

`I_20252SEN351_INEZA_ELEC_DB`
## 9. Power BI Dashboard Implementation

An interactive Power BI dashboard was developed to visualize electricity consumption and peak demand across the three distribution zones.

The dashboard provides a visual overview of electricity consumption, distribution zones and peak-demand alerts.

### 9.1 Dashboard Components

The dashboard includes the following components:

**1. KPI Cards**

Three KPI cards were created to display important system statistics:

- Total Electricity Readings: 157.25K
- Total Distribution Zones: 3
- Total Peak Demand Alerts: 7.87K

**2. Average Electricity Consumption by Distribution Zone**

A clustered column chart was created to compare average electricity consumption across the three distribution zones.

**3. Peak Electricity Demand Over Time**

A line chart was created to visualize peak electricity demand over time.

**4. Peak Demand Alerts and Status Monitoring**

A table was created to display:
- Alert ID
- Reading ID
- Alert Date
- Alert Status

**5. Distribution Zone Slicer**

A slicer was added to allow users to filter dashboard information by Zone 1, Zone 2 and Zone 3.

**6. Electricity Consumption Distribution by Zone**

A donut chart was created to display the contribution of each distribution zone to total electricity consumption.

### 9.2 Dashboard Testing

The dashboard was tested by selecting different distribution zones using the slicer.

The visualizations were checked to confirm that the selected zone filters the displayed information.

The completed dashboard was saved as:

`Electricity_Consumption_Dashboard.pbix`

### 9.3 Dashboard Benefits

The Power BI dashboard improves the presentation and interpretation of electricity consumption data.

It helps users:
- Monitor electricity consumption across distribution zones.
- Identify peak-demand patterns.
- Review generated alerts.
- Compare consumption between zones.
- Interact with electricity consumption information through visual filters.
## 10. Testing Results Summary

| Test | Result |
|---|---|
| Restricted-day function compilation | Successful |
| Restricted-day function testing | Successful |
| INSERT trigger testing | Successful |
| UPDATE trigger testing | Successful |
| DELETE trigger testing | Successful |
| Audit logging | Successful |
| SQL Trace Transaction 1 | Successful |
| SQL Trace Transaction 2 | Successful |
| TKPROF report generation | Successful |
| Performance comparison | Completed |
| SQL injection protection test | Passed |
| System privilege inspection | Successful |
| Object privilege inspection | Completed |
| Consumption table access test | Successful |

## 11. Conclusion

Phase VI successfully demonstrated database security controls, activity monitoring and performance analysis for the Electricity Consumption and Peak Demand Monitoring System.

The restricted-day function and database triggers controlled data modification operations. Audit logging recorded permitted database activities.

SQL Trace and TKPROF were used to collect and compare performance statistics for two transactions.

The SQL injection protection test demonstrated that the supplied malicious-looking input was treated as ordinary data. Database privilege inspection also confirmed the current user's system privilege and successful access to the consumption table.

Overall, the Phase VI activities improved the system's database monitoring, security testing and performance evaluation capabilities.

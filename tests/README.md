# Phase V – Testing Documentation

**Student Name:** Ineza Twahirwa Shemsa  
**Student ID:** 20252SEN351  
**Group:** I  
**Project Title:** Electricity Consumption and Peak Demand Monitoring System

## 1. Introduction

This folder contains SQL test scripts and test results for the PL/SQL components developed in Phase V.

The tests verify that procedures, functions, packages, and transaction controls work correctly.

## 2. Test Scripts

| File | Description |
|---|---|
| `01_test_procedures.sql` | Tests the five stored procedures. |
| `02_test_functions.sql` | Tests the three database functions. |
| `03_test_package.sql` | Tests the electricity monitoring package. |
| `04_test_transaction_control.sql` | Tests SAVEPOINT, ROLLBACK, and COMMIT. |
| `test_results.md` | Records expected and actual test results. |

## 3. Testing Categories

The tests cover:

- Normal inputs and successful execution.
- Edge cases, including zero consumption.
- Invalid inputs, including negative consumption and invalid zone IDs.
- IN, OUT, and IN OUT parameter handling.
- Package function execution.
- Transaction rollback verification.

## 4. Expected Results

The procedures, functions, and package should execute successfully with valid inputs. Invalid inputs should produce appropriate error messages. Transaction rollback should restore the original database values.

## 5. Conclusion

The test scripts provide evidence that the Phase V PL/SQL components have been tested for normal, edge, and invalid conditions.

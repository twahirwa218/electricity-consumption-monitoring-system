Data Quality Report

1. Dataset Overview

* Dataset Name: Power Consumption of Tetouan City
* File Name: Tetuan City power consumption.csv
* Number of Records: 52,416
* Number of Columns: 9
* Date Range: 1 January 2017 to 30 December 2017
* Recording Interval: Every 10 minutes
* Data Format: CSV

2. Data Quality Checks

The original dataset was examined to identify possible data quality issues.

Quality Check	Result
Missing values	0
Duplicate full records	0
Duplicate timestamps	0
Invalid date/time values	0
Inconsistent time intervals	0
Numeric measurement columns	8

3. Issues Identified

The following observations were made:

1. Column naming inconsistency: The column names for Zone 2 and Zone 3 contain extra spaces before the words “Power Consumption”.
2. DateTime format: The DateTime column is stored as text in the CSV file and will need conversion into a proper date/time format during implementation.
3. Numeric values: The eight measurement columns contain numeric values and can be converted into appropriate numeric database fields.

4. Data Quality Summary

The dataset contains 52,416 records and has no missing values, duplicate records, or duplicate timestamps. All date/time values were successfully interpreted, and the records follow a consistent 10-minute interval.

The main issues identified are inconsistent column naming and the DateTime column being stored as text.

5. Cleaning Status

No changes or corrections have been made to the original CSV file during this assessment. The original dataset has been preserved in its raw form.

Data cleaning and transformation will be carried out in a later project phase.

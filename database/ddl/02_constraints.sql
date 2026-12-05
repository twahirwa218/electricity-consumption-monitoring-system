-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 02_constraints.sql
-- Purpose: Verify and document table constraints.
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    STATUS,
    VALIDATED
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'TIME_DIMENSION',
    'WEATHER_READING',
    'DISTRIBUTION_ZONE',
    'CONSUMPTION_READING',
    'PEAK_DEMAND_ALERT'
)
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

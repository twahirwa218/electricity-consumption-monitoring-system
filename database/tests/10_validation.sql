-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System
-- Script: 10_validation.sql
-- Purpose: Validate loaded records, relationships,
-- constraints, views, and data integrity.
-- 1. Verify record counts in all project tables

SELECT 'TIME_DIMENSION' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS
FROM TIME_DIMENSION
UNION ALL
SELECT 'WEATHER_READING', COUNT(*)
FROM WEATHER_READING
UNION ALL
SELECT 'DISTRIBUTION_ZONE', COUNT(*)
FROM DISTRIBUTION_ZONE
UNION ALL
SELECT 'CONSUMPTION_READING', COUNT(*)
FROM CONSUMPTION_READING
UNION ALL
SELECT 'PEAK_DEMAND_ALERT', COUNT(*)
FROM PEAK_DEMAND_ALERT;

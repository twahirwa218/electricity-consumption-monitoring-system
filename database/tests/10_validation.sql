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

-- 2. Verify no orphan weather records exist

SELECT COUNT(*) AS ORPHAN_WEATHER_RECORDS
FROM WEATHER_READING w
LEFT JOIN TIME_DIMENSION t
    ON w.Time_ID = t.Time_ID
WHERE t.Time_ID IS NULL;

-- 3. Verify no orphan consumption records exist

SELECT COUNT(*) AS ORPHAN_CONSUMPTION_RECORDS
FROM CONSUMPTION_READING c
LEFT JOIN TIME_DIMENSION t
    ON c.Time_ID = t.Time_ID
LEFT JOIN DISTRIBUTION_ZONE z
    ON c.Zone_ID = z.Zone_ID
WHERE t.Time_ID IS NULL
   OR z.Zone_ID IS NULL;
-- 4. Verify reporting view

SELECT *
FROM VW_ELECTRICITY_REPORTING
FETCH FIRST 10 ROWS ONLY;

-- 5. Verify zone consumption summary

SELECT *
FROM VW_ZONE_CONSUMPTION_SUMMARY;

-- 6. Verify protected active alerts view

SELECT *
FROM VW_ACTIVE_PEAK_ALERTS
FETCH FIRST 10 ROWS ONLY;

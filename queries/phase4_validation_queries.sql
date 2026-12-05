/*
Student: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
File: Phase IV Validation Queries
*/

-- 1. JOIN: Display consumption with time and distribution zone
SELECT
    c.Reading_ID,
    t.DateTime,
    z.Zone_Name,
    c.Consumption
FROM CONSUMPTION_READING c
JOIN TIME_DIMENSION t ON c.Time_ID = t.Time_ID
JOIN DISTRIBUTION_ZONE z ON c.Zone_ID = z.Zone_ID
FETCH FIRST 20 ROWS ONLY;

-- 2. GROUP BY: Total consumption per distribution zone
SELECT
    z.Zone_Name,
    COUNT(c.Reading_ID) AS Total_Readings,
    SUM(c.Consumption) AS Total_Consumption,
    AVG(c.Consumption) AS Average_Consumption
FROM DISTRIBUTION_ZONE z
JOIN CONSUMPTION_READING c ON z.Zone_ID = c.Zone_ID
GROUP BY z.Zone_Name
ORDER BY z.Zone_Name;

-- 3. SUBQUERY: Find readings above the overall average consumption
SELECT
    Reading_ID,
    Time_ID,
    Zone_ID,
    Consumption
FROM CONSUMPTION_READING
WHERE Consumption > (
    SELECT AVG(Consumption)
    FROM CONSUMPTION_READING
)
FETCH FIRST 20 ROWS ONLY;

-- 4. VIEW: Verify the electricity reporting view
SELECT *
FROM VW_ELECTRICITY_REPORTING
FETCH FIRST 20 ROWS ONLY;

-- 5. VIEW: Verify the zone consumption summary
SELECT *
FROM VW_ZONE_CONSUMPTION_SUMMARY;

-- 6. VIEW: Verify active peak-demand alerts
SELECT *
FROM VW_ACTIVE_PEAK_ALERTS
FETCH FIRST 20 ROWS ONLY;

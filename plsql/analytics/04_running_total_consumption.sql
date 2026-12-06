/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Calculates cumulative electricity consumption by zone.

Business Question:
How does total electricity consumption accumulate
over time in each distribution zone?
*/

SELECT
    READING_ID,
    ZONE_ID,
    CONSUMPTION,
    SUM(CONSUMPTION) OVER (
        PARTITION BY ZONE_ID
        ORDER BY READING_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM CONSUMPTION_READING;

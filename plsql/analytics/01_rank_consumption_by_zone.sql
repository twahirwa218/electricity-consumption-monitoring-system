/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Ranks electricity consumption readings within each zone.

Business Question:
Which electricity readings have the highest consumption
in each distribution zone?
*/

SELECT
    READING_ID,
    ZONE_ID,
    CONSUMPTION,
    RANK() OVER (
        PARTITION BY ZONE_ID
        ORDER BY CONSUMPTION DESC
    ) AS CONSUMPTION_RANK
FROM CONSUMPTION_READING;

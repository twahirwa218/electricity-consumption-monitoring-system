/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Compares current consumption with previous consumption.

Business Question:
How does each electricity reading compare with the
previous reading in the same distribution zone?
*/

SELECT
    READING_ID,
    ZONE_ID,
    CONSUMPTION,
    LAG(CONSUMPTION) OVER (
        PARTITION BY ZONE_ID
        ORDER BY READING_ID
    ) AS PREVIOUS_CONSUMPTION
FROM CONSUMPTION_READING;

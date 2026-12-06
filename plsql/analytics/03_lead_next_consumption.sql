/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Compares current consumption with the next consumption reading.

Business Question:
What is the next electricity consumption value
in each distribution zone?
*/

SELECT
    READING_ID,
    ZONE_ID,
    CONSUMPTION,
    LEAD(CONSUMPTION) OVER (
        PARTITION BY ZONE_ID
        ORDER BY READING_ID
    ) AS NEXT_CONSUMPTION
FROM CONSUMPTION_READING;

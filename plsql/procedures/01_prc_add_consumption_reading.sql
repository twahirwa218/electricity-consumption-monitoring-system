/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Adds a new electricity consumption reading.
*/

CREATE OR REPLACE PROCEDURE PRC_ADD_CONSUMPTION_READING
(
    P_TIME_ID IN CONSUMPTION_READING.TIME_ID%TYPE,
    P_ZONE_ID IN CONSUMPTION_READING.ZONE_ID%TYPE,
    P_CONSUMPTION IN CONSUMPTION_READING.CONSUMPTION%TYPE,
    P_READING_ID OUT CONSUMPTION_READING.READING_ID%TYPE
)
AS
BEGIN
    IF P_CONSUMPTION IS NULL OR P_CONSUMPTION < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid electricity consumption value.');
    END IF;

    INSERT INTO CONSUMPTION_READING
    (
        READING_ID,
        TIME_ID,
        ZONE_ID,
        CONSUMPTION
    )
    VALUES
    (
        (SELECT NVL(MAX(READING_ID), 0) + 1
         FROM CONSUMPTION_READING),
        P_TIME_ID,
        P_ZONE_ID,
        P_CONSUMPTION
    )
    RETURNING READING_ID INTO P_READING_ID;

    DBMS_OUTPUT.PUT_LINE('Electricity reading added successfully.');

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Unable to add electricity reading: ' || SQLERRM
        );
END;
/

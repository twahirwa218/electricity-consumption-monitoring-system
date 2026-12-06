/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Finds the highest electricity consumption in a distribution zone.
*/

CREATE OR REPLACE FUNCTION FN_PEAK_CONSUMPTION_BY_ZONE
(
    P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
)
RETURN NUMBER
AS
    V_PEAK CONSUMPTION_READING.CONSUMPTION%TYPE;
    V_ZONE_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_ZONE_COUNT
    FROM DISTRIBUTION_ZONE
    WHERE ZONE_ID = P_ZONE_ID;

    IF V_ZONE_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20050, 'Distribution zone does not exist.');
    END IF;

    SELECT MAX(CONSUMPTION)
    INTO V_PEAK
    FROM CONSUMPTION_READING
    WHERE ZONE_ID = P_ZONE_ID;

    RETURN V_PEAK;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Unable to calculate peak consumption: ' || SQLERRM
        );
END;
/

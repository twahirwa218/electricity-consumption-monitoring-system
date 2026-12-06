/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Package body implementing electricity monitoring functions.
*/

CREATE OR REPLACE PACKAGE BODY PKG_ELECTRICITY_MONITOR
AS
    -- Private helper function
    FUNCTION ZONE_EXISTS
    (
        P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
    )
    RETURN BOOLEAN
    AS
        V_COUNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_COUNT
        FROM DISTRIBUTION_ZONE
        WHERE ZONE_ID = P_ZONE_ID;

        RETURN V_COUNT > 0;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20070,
                'Unable to check distribution zone.'
            );
    END ZONE_EXISTS;


    -- Calculate average consumption
    FUNCTION GET_AVERAGE_CONSUMPTION
    (
        P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
    )
    RETURN NUMBER
    AS
        V_AVERAGE NUMBER;
    BEGIN
        IF NOT ZONE_EXISTS(P_ZONE_ID) THEN
            RAISE_APPLICATION_ERROR(
                -20071,
                'Distribution zone does not exist.'
            );
        END IF;

        SELECT AVG(CONSUMPTION)
        INTO V_AVERAGE
        FROM CONSUMPTION_READING
        WHERE ZONE_ID = P_ZONE_ID;

        RETURN V_AVERAGE;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20072,
                'Unable to calculate average consumption.'
            );
    END GET_AVERAGE_CONSUMPTION;


    -- Calculate peak consumption
    FUNCTION GET_PEAK_CONSUMPTION
    (
        P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
    )
    RETURN NUMBER
    AS
        V_PEAK NUMBER;
    BEGIN
        IF NOT ZONE_EXISTS(P_ZONE_ID) THEN
            RAISE_APPLICATION_ERROR(
                -20073,
                'Distribution zone does not exist.'
            );
        END IF;

        SELECT MAX(CONSUMPTION)
        INTO V_PEAK
        FROM CONSUMPTION_READING
        WHERE ZONE_ID = P_ZONE_ID;

        RETURN V_PEAK;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20074,
                'Unable to calculate peak consumption.'
            );
    END GET_PEAK_CONSUMPTION;

END PKG_ELECTRICITY_MONITOR;
/

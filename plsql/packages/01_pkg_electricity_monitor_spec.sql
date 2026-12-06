/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Package specification for electricity monitoring operations.
*/

CREATE OR REPLACE PACKAGE PKG_ELECTRICITY_MONITOR
AS
    FUNCTION GET_AVERAGE_CONSUMPTION
    (
        P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
    )
    RETURN NUMBER;

    FUNCTION GET_PEAK_CONSUMPTION
    (
        P_ZONE_ID IN DISTRIBUTION_ZONE.ZONE_ID%TYPE
    )
    RETURN NUMBER;

END PKG_ELECTRICITY_MONITOR;
/

/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Updates the status of a peak-demand alert.
*/

CREATE OR REPLACE PROCEDURE PRC_UPDATE_ALERT_STATUS
(
    P_ALERT_ID IN PEAK_DEMAND_ALERT.ALERT_ID%TYPE,
    P_NEW_STATUS IN PEAK_DEMAND_ALERT.ALERT_STATUS%TYPE
)
AS
BEGIN
    IF P_NEW_STATUS IS NULL OR P_NEW_STATUS NOT IN ('ACTIVE', 'RESOLVED') THEN
        RAISE_APPLICATION_ERROR(-20020, 'Invalid alert status.');
    END IF;

    UPDATE PEAK_DEMAND_ALERT
    SET ALERT_STATUS = P_NEW_STATUS
    WHERE ALERT_ID = P_ALERT_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Alert does not exist.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Alert status updated successfully.');

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'Unable to update alert status: ' || SQLERRM
        );
END;
/

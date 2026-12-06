/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Accumulates alert counts using an IN OUT parameter.
*/

CREATE OR REPLACE PROCEDURE PRC_ACCUMULATE_ALERT_COUNT
(
    P_NEW_COUNT IN NUMBER,
    P_TOTAL_COUNT IN OUT NUMBER
)
AS
BEGIN
    IF P_NEW_COUNT IS NULL OR P_NEW_COUNT < 0 THEN
        RAISE_APPLICATION_ERROR(-20080, 'Invalid alert count.');
    END IF;

    P_TOTAL_COUNT := NVL(P_TOTAL_COUNT, 0) + P_NEW_COUNT;

    DBMS_OUTPUT.PUT_LINE(
        'Updated total alert count: ' || P_TOTAL_COUNT
    );

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20081,
            'Unable to accumulate alert count: ' || SQLERRM
        );
END;
/

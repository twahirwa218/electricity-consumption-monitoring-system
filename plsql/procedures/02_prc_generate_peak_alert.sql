/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Generates alerts when electricity consumption exceeds a threshold.
*/

CREATE OR REPLACE PROCEDURE PRC_GENERATE_PEAK_ALERT
(
    P_READING_ID IN CONSUMPTION_READING.READING_ID%TYPE,
    P_THRESHOLD IN CONSUMPTION_READING.CONSUMPTION%TYPE
)
AS
    V_CONSUMPTION CONSUMPTION_READING.CONSUMPTION%TYPE;
BEGIN
    IF P_THRESHOLD IS NULL OR P_THRESHOLD < 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Invalid consumption threshold.');
    END IF;

    SELECT CONSUMPTION
    INTO V_CONSUMPTION
    FROM CONSUMPTION_READING
    WHERE READING_ID = P_READING_ID;

    IF V_CONSUMPTION > P_THRESHOLD THEN
        INSERT INTO PEAK_DEMAND_ALERT
        (
            ALERT_ID,
            READING_ID,
            ALERT_DATE,
            ALERT_STATUS
        )
        VALUES
        (
            SEQ_PEAK_ALERT.NEXTVAL,
            P_READING_ID,
            SYSDATE,
            'ACTIVE'
        );

        DBMS_OUTPUT.PUT_LINE('Peak-demand alert generated.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Consumption is within the threshold.');
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20011, 'Electricity reading does not exist.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Unable to generate peak-demand alert: ' || SQLERRM
        );
END;
/

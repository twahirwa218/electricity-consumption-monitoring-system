-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak Demand Monitoring System
-- File: 04_test_transaction_control.sql

SET SERVEROUTPUT ON;

DECLARE
    V_ALERT_ID PEAK_DEMAND_ALERT.ALERT_ID%TYPE;
    V_OLD_STATUS PEAK_DEMAND_ALERT.ALERT_STATUS%TYPE;
    V_NEW_STATUS PEAK_DEMAND_ALERT.ALERT_STATUS%TYPE;
    V_AFTER_ROLLBACK PEAK_DEMAND_ALERT.ALERT_STATUS%TYPE;
BEGIN
    -- Get an existing alert
    SELECT ALERT_ID, ALERT_STATUS
    INTO V_ALERT_ID, V_OLD_STATUS
    FROM PEAK_DEMAND_ALERT
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Original status: ' || V_OLD_STATUS);

    -- Create a savepoint
    SAVEPOINT PHASE5_TEST;

    -- Temporarily change the alert status
    IF V_OLD_STATUS = 'ACTIVE' THEN
        V_NEW_STATUS := 'RESOLVED';
    ELSE
        V_NEW_STATUS := 'ACTIVE';
    END IF;

    UPDATE PEAK_DEMAND_ALERT
    SET ALERT_STATUS = V_NEW_STATUS
    WHERE ALERT_ID = V_ALERT_ID;

    DBMS_OUTPUT.PUT_LINE('Temporary status: ' || V_NEW_STATUS);

    -- Undo the temporary update
    ROLLBACK TO PHASE5_TEST;

    -- Check whether the original status was restored
    SELECT ALERT_STATUS
    INTO V_AFTER_ROLLBACK
    FROM PEAK_DEMAND_ALERT
    WHERE ALERT_ID = V_ALERT_ID;

    DBMS_OUTPUT.PUT_LINE('Status after rollback: ' || V_AFTER_ROLLBACK);

    IF V_AFTER_ROLLBACK = V_OLD_STATUS THEN
        DBMS_OUTPUT.PUT_LINE('SUCCESS: Rollback restored the original status.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('ERROR: Rollback verification failed.');
    END IF;

    COMMIT;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('No alert record was found.');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction test failed: ' || SQLERRM);
END;
/

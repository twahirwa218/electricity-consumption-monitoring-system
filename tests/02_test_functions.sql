-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak Demand Monitoring System
-- File: 02_test_functions.sql

SET SERVEROUTPUT ON;

-- Test 1: Average consumption for Zone 1
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zone 1 Average: ' ||
        FN_AVG_CONSUMPTION_BY_ZONE(1)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 failed: ' || SQLERRM);
END;
/

-- Test 2: Peak consumption for Zone 1
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zone 1 Peak: ' ||
        FN_PEAK_CONSUMPTION_BY_ZONE(1)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2 failed: ' || SQLERRM);
END;
/

-- Test 3: Validate normal consumption
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        '35000 validation: ' ||
        FN_VALIDATE_CONSUMPTION(35000)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 failed: ' || SQLERRM);
END;
/

-- Test 4: Validate zero consumption
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zero validation: ' ||
        FN_VALIDATE_CONSUMPTION(0)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 4 failed: ' || SQLERRM);
END;
/

-- Test 5: Validate negative consumption
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Negative validation: ' ||
        FN_VALIDATE_CONSUMPTION(-100)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 5 failed: ' || SQLERRM);
END;
/

-- Test 6: Invalid zone for average consumption
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        FN_AVG_CONSUMPTION_BY_ZONE(99999)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Invalid zone test: ' || SQLERRM);
END;
/

-- Test 7: Invalid zone for peak consumption
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        FN_PEAK_CONSUMPTION_BY_ZONE(99999)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Invalid zone test: ' || SQLERRM);
END;
/

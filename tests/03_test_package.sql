-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak Demand Monitoring System
-- File: 03_test_package.sql

SET SERVEROUTPUT ON;

-- Test 1: Get average consumption for Zone 1
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zone 1 Average: ' ||
        PKG_ELECTRICITY_MONITOR.GET_AVERAGE_CONSUMPTION(1)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 failed: ' || SQLERRM);
END;
/

-- Test 2: Get peak consumption for Zone 1
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zone 1 Peak: ' ||
        PKG_ELECTRICITY_MONITOR.GET_PEAK_CONSUMPTION(1)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2 failed: ' || SQLERRM);
END;
/

-- Test 3: Test average consumption for Zone 3
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Zone 3 Average: ' ||
        PKG_ELECTRICITY_MONITOR.GET_AVERAGE_CONSUMPTION(3)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3 failed: ' || SQLERRM);
END;
/

-- Test 4: Test invalid zone
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        PKG_ELECTRICITY_MONITOR.GET_AVERAGE_CONSUMPTION(99999)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Invalid zone test: ' || SQLERRM);
END;
/

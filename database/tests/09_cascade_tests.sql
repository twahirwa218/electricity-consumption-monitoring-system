-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System
-- Script: 09_cascade_tests.sql
-- Purpose: Demonstrate ON DELETE CASCADE,
-- ON DELETE SET NULL, and default NO ACTION behavior.
-- TEST 1: ON DELETE CASCADE
INSERT INTO TIME_DIMENSION
VALUES (900001, TIMESTAMP '2099-01-01 00:00:00');

INSERT INTO WEATHER_READING
    (Weather_ID, Time_ID, Temperature)
VALUES (900001, 900001, 25);

DELETE FROM TIME_DIMENSION
WHERE Time_ID = 900001;

-- Expected: Weather child record is deleted automatically.

-- TEST 2: ON DELETE SET NULL
INSERT INTO TIME_DIMENSION
VALUES (900002, TIMESTAMP '2099-01-02 00:00:00');

INSERT INTO CONSUMPTION_READING
    (Reading_ID, Time_ID, Zone_ID, Consumption)
VALUES (900002, 900002, 1, 123.45);

INSERT INTO PEAK_DEMAND_ALERT
    (Alert_ID, Reading_ID, Alert_Date, Alert_Status)
VALUES (900002, 900002, TIMESTAMP '2099-01-02 00:00:00', 'ACTIVE');

DELETE FROM CONSUMPTION_READING
WHERE Reading_ID = 900002;

-- Expected: Alert remains and Reading_ID becomes NULL.

-- TEST 3: DEFAULT NO ACTION
INSERT INTO TIME_DIMENSION
VALUES (900003, TIMESTAMP '2099-01-03 00:00:00');

INSERT INTO CONSUMPTION_READING
    (Reading_ID, Time_ID, Zone_ID, Consumption)
VALUES (900003, 900003, 1, 150.00);

DELETE FROM TIME_DIMENSION
WHERE Time_ID = 900003;

-- Expected: ORA-02292 because a child record exists.

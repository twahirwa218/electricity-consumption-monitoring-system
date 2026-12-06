/*
Student Name: Ineza Twahirwa Shemsa
Student ID: 20252SEN351
Group: I
Project: Electricity Consumption and Peak Demand Monitoring System
Description: Validates electricity consumption values.
*/

CREATE OR REPLACE FUNCTION FN_VALIDATE_CONSUMPTION
(
    P_CONSUMPTION IN CONSUMPTION_READING.CONSUMPTION%TYPE
)
RETURN VARCHAR2
AS
BEGIN
    IF P_CONSUMPTION IS NULL OR P_CONSUMPTION < 0 THEN
        RETURN 'INVALID';
    ELSE
        RETURN 'VALID';
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20060,
            'Unable to validate consumption: ' || SQLERRM
        );
END;
/

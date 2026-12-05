-- Student Name: Ineza Twahirwa Shemsa
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 05_staging_load.sql
-- Purpose: Create a staging table for importing the original electricity dataset.
CREATE TABLE STG_ELECTRICITY_RAW (
    ROW_INDEX VARCHAR2(50),
    DATETIME_TEXT VARCHAR2(50),
    TEMPERATURE_TEXT VARCHAR2(50),
    HUMIDITY_TEXT VARCHAR2(50),
    WIND_SPEED_TEXT VARCHAR2(50),
    GENERAL_DIFFUSE_FLOWS_TEXT VARCHAR2(50),
    DIFFUSE_FLOWS_TEXT VARCHAR2(50),
    ZONE1_CONSUMPTION_TEXT VARCHAR2(50),
    ZONE2_CONSUMPTION_TEXT VARCHAR2(50),
    ZONE3_CONSUMPTION_TEXT VARCHAR2(50)
)
TABLESPACE ELEC_DATA;

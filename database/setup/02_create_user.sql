-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 02_create_user.sql

-- Connect to the project PDB as SYSDBA.
ALTER SESSION SET CONTAINER = I_20252SEN351_INEZA_ELEC_DB;

-- The administrator was created during PDB creation.
-- Grant the required administrator privileges.
GRANT DBA TO ineza_admin;
GRANT CREATE SESSION TO ineza_admin;

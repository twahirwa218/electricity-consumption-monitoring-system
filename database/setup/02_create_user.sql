-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 02_create_user.sql

-- Connect to the project PDB as SYSDBA before running these commands.
ALTER SESSION SET CONTAINER = I_20252SEN351_INEZA_ELEC_DB;

-- Create the project administrator
CREATE USER ineza_admin IDENTIFIED BY ineza;

-- Grant administrator privileges
GRANT DBA TO ineza_admin;

-- Allow the administrator to log in
GRANT CREATE SESSION TO ineza_admin;

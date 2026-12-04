-- Student Name: Ineza
-- Student ID: 20252SEN351
-- Group: I
-- Project: Electricity Consumption and Peak-Demand Monitoring System for Distribution Networks
-- Script: 01_create_pdb.sql

-- Create the project Pluggable Database
CREATE PLUGGABLE DATABASE I_20252SEN351_INEZA_ELEC_DB
ADMIN USER ineza_admin IDENTIFIED BY ineza
FILE_NAME_CONVERT = (
  'C:\APP\USER\PRODUCT\21C\ORADATA\XE\PDBSEED\',
  'C:\APP\USER\PRODUCT\21C\ORADATA\XE\INEZA_ELEC\'
);

-- Open the PDB
ALTER PLUGGABLE DATABASE I_20252SEN351_INEZA_ELEC_DB OPEN;

-- Save the open state
ALTER PLUGGABLE DATABASE I_20252SEN351_INEZA_ELEC_DB SAVE STATE;

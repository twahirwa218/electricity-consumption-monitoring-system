Data Dictionary

1. TIME_DIMENSION

Column Name	Description	Key	Required	Unique
Time_ID	Unique identifier for each timestamp	Primary Key	Yes	Yes
DateTime	Date and time when measurements were recorded	—	Yes	Yes

2. WEATHER_READING

Column Name	Description	Key	Required	Unique
Time_ID	Identifies the time associated with weather measurements	Primary Key, Foreign Key	Yes	Yes
Temperature	Recorded temperature at that time	—	Yes	No
Humidity	Recorded humidity at that time	—	Yes	No
Wind_Speed	Recorded wind speed	—	Yes	No
General_Diffuse_Flows	General diffuse flow measurement	—	Yes	No
Diffuse_Flows	Diffuse flow measurement	—	Yes	No

3. DISTRIBUTION_ZONE

Column Name	Description	Key	Required	Unique
Zone_ID	Unique identifier for each distribution zone	Primary Key	Yes	Yes
Zone_Name	Name of the distribution zone, such as Zone 1, Zone 2, or Zone 3	—	Yes	Yes

4. CONSUMPTION_READING

Column Name	Description	Key	Required	Unique
Reading_ID	Unique identifier for each consumption reading	Primary Key	Yes	Yes
Time_ID	Identifies when the consumption was recorded	Foreign Key	Yes	No
Zone_ID	Identifies the distribution zone	Foreign Key	Yes	No
Consumption	Electricity consumption recorded for a zone at a particular time	—	Yes	No

Additional constraint: The combination of Time_ID and Zone_ID must be unique.

5. PEAK_DEMAND_ALERT

Column Name	Description	Key	Required	Unique
Alert_ID	Unique identifier for each peak-demand alert	Primary Key	Yes	Yes
Reading_ID	Identifies the consumption reading that generated the alert	Foreign Key	Yes	No
Alert_Date	Date and time when the alert was generated	—	Yes	No
Alert_Status	Current status of the alert	—	Yes	No

Note: PEAK_DEMAND_ALERT is a proposed system-generated table. Its information is not included in the original CSV dataset.

6. Relationships

1. TIME_DIMENSION has a one-to-one relationship with WEATHER_READING.
2. TIME_DIMENSION has a one-to-many relationship with CONSUMPTION_READING.
3. DISTRIBUTION_ZONE has a one-to-many relationship with CONSUMPTION_READING.
4. CONSUMPTION_READING has a one-to-many relationship with PEAK_DEMAND_ALERT.

7. Conclusion

The data dictionary describes the five tables, their columns, keys, and constraints. It provides a clear reference for implementing the database in Oracle.

Oracle data types and column sizes will be specified during the physical database design phase.
## Phase IV — Final Table Design

### 1. TIME_DIMENSION

**Purpose:**
This table stores each unique date and time of electricity consumption measurements. It provides a time reference for connecting consumption readings and weather readings.

**Normalization (3NF):**
The table is in Third Normal Form (3NF) because each column describes the time record, and the attributes depend on the primary key. DateTime is unique to prevent duplicate time records.

**Keys:**
- Primary Key: Time_ID
- Unique Key: DateTime

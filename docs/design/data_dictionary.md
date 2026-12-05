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

## 1. TIME_DIMENSION

**Purpose:** Stores the unique date and time of each electricity measurement.

**Normalization:** The table is in 3NF because each attribute describes the time record and depends on its primary key.

**Keys:**
- Primary Key: Time_ID
- Unique Key: DateTime

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| Time_ID | NUMBER(10) | No | PRIMARY KEY | Uniquely identifies each time record. |
| DateTime | TIMESTAMP | No | UNIQUE, NOT NULL | Stores the exact date and time of each measurement and prevents duplicate timestamps. |

## 2. WEATHER_READING

**Purpose:** Stores weather measurements recorded at each time interval, including temperature, humidity, wind speed and diffuse flows.

**Normalization:** The table is in 3NF because each weather measurement belongs to one weather record, identified by Weather_ID. Time_ID links the weather record to TIME_DIMENSION.

**Keys:**
- Primary Key: Weather_ID
- Foreign Key: Time_ID references TIME_DIMENSION(Time_ID)
- Unique Key: Time_ID

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| Weather_ID | NUMBER(10) | No | PRIMARY KEY | Uniquely identifies each weather record. |
| Time_ID | NUMBER(10) | No | FOREIGN KEY, UNIQUE | Connects the weather record to its corresponding time record and prevents duplicate weather records for the same time. |
| Temperature | NUMBER(8,2) | No | NOT NULL | Stores the recorded temperature. |
| Humidity | NUMBER(5,2) | Yes | CHECK (Humidity BETWEEN 0 AND 100) | Stores humidity as a percentage between 0 and 100. |
| Wind_Speed | NUMBER(8,2) | Yes | CHECK (Wind_Speed >= 0) | Stores wind speed; negative values are not allowed. |
| General_Diffuse_Flows | NUMBER(10,2) | Yes | CHECK (General_Diffuse_Flows >= 0) | Stores general diffuse flow measurements. |
| Diffuse_Flows | NUMBER(10,2) | Yes | CHECK (Diffuse_Flows >= 0) | Stores diffuse flow measurements. |

## 3. DISTRIBUTION_ZONE

**Purpose:** Stores the distribution zones where electricity consumption is measured.

**Normalization:** The table is in 3NF because each zone is stored once, and its attributes depend on the zone's primary key.

**Keys:**
- Primary Key: Zone_ID
- Unique Key: Zone_Name

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| Zone_ID | NUMBER(10) | No | PRIMARY KEY | Uniquely identifies each distribution zone. |
| Zone_Name | VARCHAR2(50) | No | UNIQUE, NOT NULL | Stores the name of each distribution zone and prevents duplicate zone names. |

## 4. CONSUMPTION_READING

**Purpose:** Stores electricity consumption measurements for each distribution zone at each recorded time.

**Normalization:** The table is in 3NF because each reading is stored as one record. Time and zone details are stored separately in their own tables, reducing data duplication.

**Keys:**
- Primary Key: Reading_ID
- Foreign Key: Time_ID references TIME_DIMENSION(Time_ID)
- Foreign Key: Zone_ID references DISTRIBUTION_ZONE(Zone_ID)
- Unique combination: Time_ID and Zone_ID

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| Reading_ID | NUMBER(10) | No | PRIMARY KEY | Uniquely identifies each electricity consumption record. |
| Time_ID | NUMBER(10) | No | FOREIGN KEY, NOT NULL | Identifies when the electricity consumption was recorded. |
| Zone_ID | NUMBER(10) | No | FOREIGN KEY, NOT NULL | Identifies the distribution zone where consumption was measured. |
| Consumption | NUMBER(12,5) | No | CHECK (Consumption >= 0) | Stores the electricity consumption value and prevents negative readings. |

## 5. PEAK_DEMAND_ALERT

**Purpose:** Stores alerts generated when electricity consumption reaches a high-demand level. It helps distribution network operators monitor and manage peak demand.

**Normalization:** The table is in 3NF because each alert has its own primary key, and its attributes depend on that key. Consumption reading details are stored separately in CONSUMPTION_READING.

**Keys:**
- Primary Key: Alert_ID
- Foreign Key: Reading_ID references CONSUMPTION_READING(Reading_ID)

| Column | Data Type | NULL? | Constraint | Why / Description |
|---|---|---|---|---|
| Alert_ID | NUMBER(10) | No | PRIMARY KEY | Uniquely identifies each peak-demand alert. |
| Reading_ID | NUMBER(10) | Yes | FOREIGN KEY, ON DELETE SET NULL | Identifies the consumption reading that generated the alert. It may be NULL if the original reading is deleted|
| Alert_Date | TIMESTAMP | No | NOT NULL | Records the date and time when the alert was generated. |
| Alert_Status | VARCHAR2(20) | No | CHECK (Alert_Status IN ('ACTIVE', 'RESOLVED')) | Shows whether the alert is still active or has been resolved. |

## Referential Actions — Foreign-Key Decision Table

| Foreign Key | Child Table | Parent Table | Rule Chosen | Reason |
|---|---|---|---|---|
| fk_weather_time | WEATHER_READING | TIME_DIMENSION | ON DELETE CASCADE | Weather records should be removed when their associated time record is deleted. |
| fk_consumption_time | CONSUMPTION_READING | TIME_DIMENSION | NO ACTION | A time record cannot be deleted while consumption readings still depend on it. |
| fk_consumption_zone | CONSUMPTION_READING | DISTRIBUTION_ZONE | NO ACTION | A distribution zone cannot be deleted while consumption readings reference it. |
| fk_alert_reading | PEAK_DEMAND_ALERT | CONSUMPTION_READING | ON DELETE SET NULL | Alerts should remain available even if their original consumption reading is deleted. |

### Handling Key Updates in Oracle

Oracle does not support ON UPDATE CASCADE for foreign keys.
Primary keys should therefore be stable and should not be changed unnecessarily.
If a key must change, the related child records must be updated carefully within a transaction.
This helps maintain referential integrity between parent and child tables.


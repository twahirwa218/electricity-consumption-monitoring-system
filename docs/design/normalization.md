Database Normalization

1. Introduction

This document explains how the Power Consumption of Tetouan City dataset is transformed from Unnormalized Form (UNF) into First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

The purpose is to reduce data redundancy, improve data organization, and maintain data integrity.

The original dataset contains 52,416 records and nine columns. Each record represents electricity consumption and weather measurements recorded every 10 minutes.

2. Unnormalized Form (UNF)

The original dataset is in a wide format. Each row contains weather measurements and electricity consumption for three distribution zones.

The three zone consumption columns form a repeating group because they represent the same type of information for different zones.

Sample UNF Records

DateTime	Temperature	Humidity	Zone 1 Consumption	Zone 2 Consumption	Zone 3 Consumption
1/1/2017 0:00	6.559	73.8	34055.6962	16128.87538	20240.96386
1/1/2017 0:10	6.414	74.5	29814.68354	19375.07599	20131.08434
1/1/2017 0:20	6.313	74.5	29128.10127	19006.68693	19668.43373

Problem identified: The three zone consumption values are stored in separate columns instead of being represented as individual zone records.

3. First Normal Form (1NF)

To achieve 1NF, each field must contain one atomic value, and repeating groups must be removed.

The three zone consumption columns are transformed into individual rows. Each row represents one zone’s consumption at a particular time.

Sample 1NF Records

DateTime	Zone_Name	Consumption
1/1/2017 0:00	Zone 1	34055.6962
1/1/2017 0:00	Zone 2	16128.87538
1/1/2017 0:00	Zone 3	20240.96386

The weather measurements are associated with the same DateTime.

Improvement: Repeating groups have been removed, and each row contains one zone’s consumption value.

4. Second Normal Form (2NF)

To achieve 2NF, the database must first be in 1NF, and every non-key attribute must depend on the whole candidate key.

The natural composite key for the normalized consumption records is:

(DateTime, Zone_Name)

The following dependencies were identified:

* Weather measurements depend on DateTime only.
* Zone information depends on Zone_Name only.
* Consumption depends on both DateTime and Zone_Name.

Therefore, the information is separated into three logical tables.

A. Time and Weather Information

DateTime	Temperature	Humidity
1/1/2017 0:00	6.559	73.8
1/1/2017 0:10	6.414	74.5
1/1/2017 0:20	6.313	74.5

B. Distribution Zone

Zone_Name

Zone 1

Zone 2

Zone 3

C. Consumption Information

DateTime	Zone_Name	Consumption
1/1/2017 0:00	Zone 1	34055.6962
1/1/2017 0:00	Zone 2	16128.87538
1/1/2017 0:00	Zone 3	20240.96386

Improvement: Partial dependencies are removed by separating time/weather information and zone information from consumption records.

5. Third Normal Form (3NF)

To achieve 3NF, the database must be in 2NF and contain no transitive dependencies.

The logical database design uses five related tables:

1. TIME_DIMENSION

Column	Description
Time_ID (PK)	Unique time identifier
DateTime	Date and time of the reading

2. WEATHER_READING

Column	Description
Time_ID (PK, FK)	References TIME_DIMENSION
Temperature	Recorded temperature
Humidity	Recorded humidity
Wind_Speed	Recorded wind speed
General_Diffuse_Flows	General diffuse flow measurement
Diffuse_Flows	Diffuse flow measurement

3. DISTRIBUTION_ZONE

Column	Description
Zone_ID (PK)	Unique zone identifier
Zone_Name	Name of the distribution zone

4. CONSUMPTION_READING

Column	Description
Reading_ID (PK)	Unique consumption reading identifier
Time_ID (FK)	References TIME_DIMENSION
Zone_ID (FK)	References DISTRIBUTION_ZONE
Consumption	Electricity consumption value

A unique constraint on (Time_ID, Zone_ID) ensures that each zone has only one consumption reading for each timestamp.

5. PEAK_DEMAND_ALERT

Column	Description
Alert_ID (PK)	Unique alert identifier
Reading_ID (FK)	References CONSUMPTION_READING
Alert_Date	Date and time the alert is generated
Alert_Status	Current status of the alert

Note: PEAK_DEMAND_ALERT is a proposed system-generated table. It does not exist in the original dataset. Alerts will be generated later using a defined peak-demand rule.

Improvement: The tables separate time, weather, zone, consumption, and alert information. This reduces unnecessary repetition and supports data integrity.

6. Mapping Original Columns to 3NF Tables

Original Dataset Column	Target Table	Target Column
DateTime	TIME_DIMENSION	DateTime
Temperature	WEATHER_READING	Temperature
Humidity	WEATHER_READING	Humidity
Wind Speed	WEATHER_READING	Wind_Speed
general diffuse flows	WEATHER_READING	General_Diffuse_Flows
diffuse flows	WEATHER_READING	Diffuse_Flows
Zone 1 Power Consumption	CONSUMPTION_READING	Consumption, linked to Zone 1
Zone 2 Power Consumption	CONSUMPTION_READING	Consumption, linked to Zone 2
Zone 3 Power Consumption	CONSUMPTION_READING	Consumption, linked to Zone 3

The primary keys, Zone_ID, Reading_ID, and alert attributes are introduced by the logical database design and are not original CSV columns.

7. Conclusion

The normalization process transforms the original wide dataset into five related tables. Repeating groups and partial dependencies are removed, and the proposed 3NF design separates time, weather, distribution zones, consumption readings, and system-generated alerts.

This structure improves data organization, reduces redundancy, and provides a foundation for the Electricity Consumption and Peak-Demand Monitoring System.
8. Example of Transforming One Raw Record into 3NF

This example demonstrates how one original CSV record is distributed into the normalized database tables.

Original Raw Record

Field	Value
DateTime	1/1/2017 0:00
Temperature	6.559
Humidity	73.8
Wind Speed	0.083
General Diffuse Flows	0.051
Diffuse Flows	0.119
Zone 1 Power Consumption	34055.6962
Zone 2 Power Consumption	16128.87538
Zone 3 Power Consumption	20240.96386

Transformation into 3NF

1. TIME_DIMENSION

The timestamp is stored once.

Time_ID	DateTime
1	1/1/2017 0:00

2. WEATHER_READING

The weather measurements are stored separately and linked to the timestamp.

Time_ID	Temperature	Humidity	Wind_Speed	General_Diffuse_Flows	Diffuse_Flows
1	6.559	73.8	0.083	0.051	0.119

3. DISTRIBUTION_ZONE

The three zone names are stored separately.

Zone_ID	Zone_Name
1	Zone 1
2	Zone 2
3	Zone 3

4. CONSUMPTION_READING

The three consumption values become three separate records.

Reading_ID	Time_ID	Zone_ID	Consumption
1	1	1	34055.6962
2	1	2	16128.87538
3	1	3	20240.96386

5. PEAK_DEMAND_ALERT

No alert record is created from this raw CSV row alone. This table will receive records later when the application detects consumption above its defined peak-demand threshold.

Explanation

One original CSV record produces one time record, one weather record, and three consumption records. The zone names are stored once in DISTRIBUTION_ZONE and referenced using Zone_ID.

This transformation reduces repeated information and supports the 3NF database design.

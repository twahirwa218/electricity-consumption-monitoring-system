Data Normalization

1. Introduction

This document explains how the electricity consumption dataset is organized into relational tables to reduce data duplication and improve data consistency.

2. Unnormalized Form (UNF)

The original dataset contains electricity consumption readings and weather measurements recorded at specific times for different distribution zones.

In UNF, the data is stored together in one table, with several types of information in the same record.

Example fields:

* Date
* Time
* Temperature
* Humidity
* Wind Speed
* Zone 1 Power Consumption
* Zone 2 Power Consumption
* Zone 3 Power Consumption

3. First Normal Form (1NF)

The dataset is organized so that each column contains a single value and each record can be uniquely identified.

The repeated zone consumption columns are converted into separate rows, with one zone reading per record.

Proposed fields:

* Reading ID
* Date and Time
* Zone
* Power Consumption
* Temperature
* Humidity
* Wind Speed

4. Second Normal Form (2NF)

The tables are organized so that every non-key attribute depends on the whole primary key.

Zone information and weather information are separated from individual consumption readings where appropriate. This removes partial dependencies.

5. Third Normal Form (3NF)

The tables are organized so that non-key attributes depend only on the primary key, not on other non-key attributes.

The proposed database contains these related tables:

1. Distribution_Zone – stores distribution zone information.
2. Consumption_Reading – stores electricity consumption readings.
3. Weather_Reading – stores weather measurements.
4. Time_Dimension – stores date and time information.
5. Peak_Demand_Alert – stores detected high-demand events.

6. Benefits of Normalization

* Reduces unnecessary data duplication.
* Improves data consistency.
* Makes data easier to maintain.
* Supports reliable electricity consumption analysis.
* Helps identify peak-demand periods.

7. Note

The final table structures and sample records will be checked against the actual downloaded dataset before the database is implemented.

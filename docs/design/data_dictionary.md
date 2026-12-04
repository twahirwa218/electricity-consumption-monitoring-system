Data Dictionary

1. Distribution_Zone

Stores information about electricity distribution zones.

Column	Description	Required	Unique
Zone_ID	Unique identifier for each zone	Yes	Yes
Zone_Name	Name of the distribution zone	Yes	Yes

2. Consumption_Reading

Stores electricity consumption measurements.

Column	Description	Required	Unique
Reading_ID	Unique identifier for each reading	Yes	Yes
Zone_ID	Identifies the distribution zone	Yes	No
Time_ID	Identifies when the reading was recorded	Yes	No
Consumption	Amount of electricity consumed	Yes	No

3. Weather_Reading

Stores weather measurements recorded during the monitoring period.

Column	Description	Required	Unique
Weather_ID	Unique identifier for each weather record	Yes	Yes
Time_ID	Identifies when the weather was recorded	Yes	No
Temperature	Recorded temperature	No	No
Humidity	Recorded humidity	No	No
Wind_Speed	Recorded wind speed	No	No

4. Time_Dimension

Stores date and time information.

Column	Description	Required	Unique
Time_ID	Unique identifier for each time record	Yes	Yes
Date	Date of the reading	Yes	No
Time	Time of the reading	Yes	No

5. Peak_Demand_Alert

Stores information about periods of high electricity demand.

Column	Description	Required	Unique
Alert_ID	Unique identifier for each alert	Yes	Yes
Zone_ID	Distribution zone where high demand was detected	Yes	No
Reading_ID	Reading associated with the alert	Yes	No
Alert_Date	Date the alert was recorded	Yes	No
Alert_Status	Status of the alert	Yes	No

6. Relationships

* One distribution zone can have many consumption readings.
* One time record can be associated with many consumption readings.
* One time record can have a weather reading.
* One distribution zone can have many peak-demand alerts.
* One consumption reading can be associated with a peak-demand alert.

7. Note

This is a proposed logical data dictionary. The final columns and relationships must be verified against the actual dataset before database implementation.

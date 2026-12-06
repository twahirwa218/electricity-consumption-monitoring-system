# Phase V – PL/SQL Test Results

**Student Name:** Ineza Twahirwa Shemsa  
**Student ID:** 20252SEN351  
**Group:** I  
**Project:** Electricity Consumption and Peak Demand Monitoring System

## 1. Procedure Testing

| Procedure | Test Case | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| PRC_ADD_CONSUMPTION_READING | Normal: 35000 | Reading inserted | Reading inserted successfully | PASS |
| PRC_ADD_CONSUMPTION_READING | Invalid: -100 | Reject negative value | Invalid consumption error returned | PASS |
| PRC_ADD_CONSUMPTION_READING | Edge: 0 | Accept zero consumption | Reading inserted successfully | PASS |
| PRC_GENERATE_PEAK_ALERT | Normal: threshold 50000 | Generate alert | Alert generated | PASS |
| PRC_GENERATE_PEAK_ALERT | Invalid: nonexistent reading | Return error | Reading does not exist error returned | PASS |
| PRC_GENERATE_PEAK_ALERT | Edge: consumption equals threshold | Do not generate alert | Consumption within threshold | PASS |
| PRC_UPDATE_ALERT_STATUS | Normal: valid status | Update alert status | Status updated successfully | PASS |
| PRC_UPDATE_ALERT_STATUS | Invalid: PENDING | Reject invalid status | Invalid alert status error returned | PASS |
| PRC_UPDATE_ALERT_STATUS | Edge: same status again | Accept valid status | Status update completed | PASS |
| PRC_PROCESS_CONSUMPTION_RECORDS | Normal: threshold 50000 | Count high-consumption records | 127 records found | PASS |
| PRC_PROCESS_CONSUMPTION_RECORDS | Invalid: -500 | Reject negative threshold | Invalid threshold error returned | PASS |
| PRC_PROCESS_CONSUMPTION_RECORDS | Edge: threshold 0 | Count positive records | 157249 records found | PASS |
| PRC_ACCUMULATE_ALERT_COUNT | Normal: 10 + 5 | Return 15 | Final total was 15 | PASS |
| PRC_ACCUMULATE_ALERT_COUNT | Invalid: -5 | Reject negative count | Invalid alert count error returned | PASS |

## 2. Function Testing

| Function | Test Case | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| FN_AVG_CONSUMPTION_BY_ZONE | Zone 1 | Return average | 32344.9706 (initial test) | PASS |
| FN_AVG_CONSUMPTION_BY_ZONE | Invalid zone 99999 | Return error | Distribution zone error returned | PASS |
| FN_AVG_CONSUMPTION_BY_ZONE | Zone 3 | Return average | 17835.4062 | PASS |
| FN_PEAK_CONSUMPTION_BY_ZONE | Zone 1 | Return maximum consumption | 52204.3951 | PASS |
| FN_PEAK_CONSUMPTION_BY_ZONE | Invalid zone 99999 | Return error | Distribution zone error returned | PASS |
| FN_PEAK_CONSUMPTION_BY_ZONE | Zone 2 | Return maximum consumption | 37408.8608 | PASS |
| FN_VALIDATE_CONSUMPTION | 35000 | Return VALID | VALID | PASS |
| FN_VALIDATE_CONSUMPTION | -100 | Return INVALID | INVALID | PASS |
| FN_VALIDATE_CONSUMPTION | 0 | Return VALID | VALID | PASS |

## 3. Package Testing

| Test Case | Expected Result | Actual Result | Status |
|---|---|---|---|
| Normal: Zone 1 | Return average and peak consumption | Average: 32345.0212; Peak: 52204.3951 | PASS |
| Invalid: Zone 99999 | Return error | Error returned for invalid zone | PASS |
| Edge: Zone 3 | Return average and peak consumption | Results returned successfully | PASS |

## 4. Transaction Control Testing

The transaction test demonstrated:

- SAVEPOINT: Created a point to which the transaction could return.
- UPDATE: Temporarily changed an alert status.
- ROLLBACK TO SAVEPOINT: Reversed the temporary update.
- Verification: Confirmed that the original alert status was restored.
- COMMIT: Completed the transaction.

**Result:** PASS

## 5. IN OUT Parameter Testing

The procedure PRC_ACCUMULATE_ALERT_COUNT was tested using an IN OUT parameter.

- Initial total: 10
- New count: 5
- Expected total: 15
- Actual total: 15

**Result:** PASS

## 6. Compilation Testing

All 10 PL/SQL objects were checked using USER_OBJECTS.

**Result:** All 10 objects had VALID compilation status.

## 7. Evidence

Screenshots of the tests and compilation results are available in the `screenshots/` folder of this repository.

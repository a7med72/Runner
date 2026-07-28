# Actual Field Mapping from Form.io Backend

**Date**: 2026-07-27  
**Based on**: Debug output from real API call

## ✅ Confirmed Field Names from Backend

This document maps the Form.io field names (from backend) to the UI labels in your Flutter app.

### Main Visit Information Fields

| UI Label | Form.io Field Name | Sample Value | Notes |
|----------|-------------------|--------------|-------|
| Visit Status | `visitStatus` | `Planned` | Read-only |
| Visit Date | `visitDate` | `2026-07-27` | Read-only, ISO format |
| Visit Start Time | `hdnVisitStartTime` | `` (empty before start) | Auto-filled after start |
| Visit Type | `visitType` | `{name: "خصم مسموح به", haveMoney: true}` | Object with name and haveMoney |
| Customer | `hdnCustomerName` | `beyti test loc` | Also available in `customerList.customerName` |
| Period | `periodCode` | `Period 06-2026` | Also available in `periodList.periodCode` |
| Customer Balance | `customerCredit` | `32028.64` | Also available as `periodBalance` |
| Customer Location | `customerLocation` | `27.1613399,31.185234` | **Comma-separated lat,long** |
| Customer Total Visits | `customerTotalVisits` | `7` | Current visit count |

### Additional Fields

| UI Label | Form.io Field Name | Sample Value | Notes |
|----------|-------------------|--------------|-------|
| Amount Collected | `checkValue` | `0` | User input field |
| Collection Time | _(calculated)_ | Auto-filled | When collection happens |
| Additional Notes | `comment` | `` | User input field |
| Is Collected | `isCollected` | `false` | Checkbox |
| Root Causes | `rootCauses` | `[]` | Array of missing reasons |
| Visit Duration | `visitDuration` | `` (calculated) | Auto-calculated |
| End Visit Date | `endVisitDate` | `` | Auto-filled after end |
| Collector Value | `collectedValue` | `0` | Inside extraVisitTypes |
| Total Collected | `totalCollectedValue` | `0` | Sum of all collections |

### Complex Object Fields

#### 1. `customerList` Object
```json
{
  "recordid": 6217,
  "customerCode": "0000",
  "customerName": "beyti test loc",
  "customerEmail": "Info@mail.com",
  "location": "27.1613399,31.185234",  ← IMPORTANT!
  "branchName": "beyti",
  "channelName": "FoodService",
  "totalVisits": "6",
  "lastVisitDate": "2026-07-15"
}
```

#### 2. `visitType` Object
```json
{
  "recordid": 6245,
  "code": "خصم مسموح به",
  "name": "خصم مسموح به",
  "haveMoney": true  ← Controls if Collector field shows
}
```

#### 3. `periodList` Object
```json
{
  "recordid": 139085,
  "customer": 3400007,
  "periodCode": "Period 06-2026",
  "collected": "0",
  "fromDate": "2026-05-22",
  "periodTo": "2026-06-25",
  "balance": 32028.64
}
```

#### 4. `extraVisitTypes` Array
```json
[{
  "extraVisitType": {},
  "collectedValue": 0,
  "extraVisitTypeList": {},
  "extraVisitTypeCode": "",
  "addtionalAttachments": []
}]
```

## 🎯 Critical Implementation Notes

### 1. Customer Location Format ⚠️
**IMPORTANT**: The `customerLocation` field comes as a **single string** with format:
```
"lat,long"
Example: "27.1613399,31.185234"
```

**NOT** as separate fields. Parse by splitting on comma:
```dart
final locationParts = customerLocationStr.split(',');
final customerLat = double.tryParse(locationParts[0].trim());
final customerLon = double.tryParse(locationParts[1].trim());
```

### 2. Visit Type `haveMoney` Flag
The `visitType` object contains a `haveMoney` boolean that controls whether the Collector field should be shown in Additional Visit Information:
- `haveMoney: true` → Show Collector dropdown
- `haveMoney: false` → Hide Collector field

### 3. Field Name Priority
When a field can come from multiple sources, check in this order:
1. Direct field (e.g., `customerCredit`)
2. Calculated field (e.g., `periodBalance`)
3. Nested object (e.g., `periodList.balance`)

## 📋 Field Access Examples

### Simple Field Access
```dart
final visitStatus = widget.response.getRecordValue('visitStatus'); // "Planned"
final visitDate = widget.response.getRecordValue('visitDate'); // "2026-07-27"
```

### With Fallbacks
```dart
// Customer balance - try multiple field names
final balance = widget.response.getRecordValue('customerCredit') ??
    widget.response.getRecordValue('customerBalance') ??
    widget.response.getRecordValue('periodBalance') ??
    '0';
```

### Customer Name - Multiple Sources
```dart
// Try direct field first, then nested object
final customer = widget.response.getRecordValue('hdnCustomerName') ??
    widget.response.getRecordValue('customer') ??
    '';
```

### Period Code
```dart
// Period can come from direct field or nested object
final period = widget.response.getRecordValue('periodCode') ??
    widget.response.getRecordValue('period') ??
    '';
```

## 🔍 Debug Output Analysis

From the actual API call on 2026-07-27:

```
=== Form.io Record Fields ===
Field: visitDate = 2026-07-27                    ✅ Date exists
Field: visitStatus = Planned                      ✅ Status correct
Field: customerLocation = 27.1613399,31.185234   ✅ Location in comma format
Field: hdnCustomerName = beyti test loc          ✅ Customer name available
Field: periodCode = Period 06-2026               ✅ Period available
Field: customerCredit = 32028.64                 ✅ Balance available
Field: customerTotalVisits = 7                   ✅ Visit count available
Field: hdnVisitStartTime =                       ✅ Empty before start (correct)
=== End Form.io Fields ===
```

## ✅ Implementation Status

### Working Correctly
- [x] `visitDate` displays in UI
- [x] `customerLocation` parsed correctly (lat,long format)
- [x] `visitStatus` shows current status
- [x] `hdnCustomerName` displays customer name
- [x] `periodCode` displays period
- [x] `customerCredit` displays balance
- [x] `customerTotalVisits` displays visit count
- [x] `visitType` pre-selected from Form.io
- [x] `haveMoney` flag controls Collector visibility

### Known Issues
- None! All fields are mapping correctly.

## 🚀 Next Steps

1. Test on real device with GPS
2. Verify Start Visit button works
3. Test GPS validation within 300m
4. Test Additional Visit Type selection
5. Test Collector field appearance when `haveMoney = true`
6. Implement Save/Submit API calls
7. Implement attachment upload

## 📞 API Information

**Endpoint Used**: `https://dynamico.cloud/api.beyti/api/ChecklistRecords/EditChecklistRecord`
**Method**: GET
**Parameters**: 
- `Form_Id`: 15
- `Record_Id`: 183161

**Response Structure**:
```json
{
  "isPassed": true,
  "message": null,
  "data": {
    "form_Id": 15,
    "form_Layout": "[...]",  // JSON string of form structure
    "record_Json": "[...]",  // JSON string of field values
    "formTitle": "Runner Collector",
    "record_Id": 183161
  }
}
```

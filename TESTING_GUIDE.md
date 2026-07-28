# Testing Guide - Forms Check List

## 🚀 Quick Start Testing

### Step 1: Add Platform Permissions

#### Android
Edit `android/app/src/main/AndroidManifest.xml` and add inside `<manifest>`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

#### iOS
Edit `ios/Runner/Info.plist` and add before `</dict>`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to verify you are at the customer site</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>We need your location to verify you are at the customer site</string>
<key>NSCameraUsageDescription</key>
<string>We need camera access to take photos during visits</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to attach images</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>We need permission to save photos</string>
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Run on Real Device

**IMPORTANT**: GPS functionality requires a real device. It won't work properly on simulator/emulator.

```bash
# For Android
flutter run

# For iOS
flutter run --release
```

## 🧪 Test Scenarios

### Scenario 1: Normal Visit Flow (Success Case)

**Preconditions**:
- User is within 300m of customer location
- Visit date is today
- GPS permission granted

**Steps**:
1. Open the form page
2. Verify Visit Type is pre-selected ✅
3. Verify Visit Date displays correctly ✅
4. Click "Start Visit" button
5. Grant location permission (if prompted)
6. Wait for GPS validation

**Expected Results**:
- ✅ Success message: "Visit started successfully"
- ✅ Start Visit button becomes disabled (gray)
- ✅ Visit Status shows "In Progress"
- ✅ Visit Time auto-fills with current time (HH:mm:ss)
- ✅ Additional Visit Type dropdown becomes enabled
- ✅ Amount Collected field becomes enabled
- ✅ Additional Notes field becomes enabled
- ✅ Save button becomes enabled
- ✅ Submit button becomes enabled

### Scenario 2: Distance Too Far (Error Case)

**Preconditions**:
- User is MORE than 300m from customer location
- Visit date is today
- GPS permission granted

**Steps**:
1. Open the form page
2. Click "Start Visit" button
3. Wait for GPS validation

**Expected Results**:
- ❌ Error message: "You are too far from the customer location (XXXm)"
- ❌ Visit does NOT start
- ⏸️ Start Visit button remains enabled (green)
- ⏸️ Form fields remain disabled

### Scenario 3: Wrong Visit Date (Error Case)

**Preconditions**:
- User is within 300m of customer location
- Visit date is NOT today
- GPS permission granted

**Steps**:
1. Open the form page
2. Click "Start Visit" button
3. Wait for GPS validation

**Expected Results**:
- ❌ Error message: "Visit date must be today"
- ❌ Visit does NOT start
- ⏸️ Start Visit button remains enabled (green)
- ⏸️ Form fields remain disabled

### Scenario 4: GPS Permission Denied (Error Case)

**Preconditions**:
- User denies location permission

**Steps**:
1. Open the form page
2. Click "Start Visit" button
3. Deny location permission when prompted

**Expected Results**:
- ❌ Error message: "GPS permission is required"
- ❌ Visit does NOT start
- ⏸️ Start Visit button remains enabled (green)
- ⏸️ Form fields remain disabled

### Scenario 5: Additional Visit Type with Collector

**Preconditions**:
- Visit has started successfully
- Select an Additional Visit Type where `haveMoney == true`

**Steps**:
1. Complete Scenario 1 (start visit)
2. Open "Additional Visit Type" dropdown
3. Select a visit type with `haveMoney == true`

**Expected Results**:
- ✅ Collector field appears below Additional Visit Type
- ✅ Collector dropdown is enabled
- ✅ Field label shows "Collector (تحصيل)"

### Scenario 6: Additional Visit Type without Collector

**Preconditions**:
- Visit has started successfully
- Select an Additional Visit Type where `haveMoney == false`

**Steps**:
1. Complete Scenario 1 (start visit)
2. Open "Additional Visit Type" dropdown
3. Select a visit type with `haveMoney == false`

**Expected Results**:
- ✅ Collector field does NOT appear
- ✅ Only Additional Visit Type shows

### Scenario 7: Attachments

**Preconditions**:
- Visit has started successfully

**Steps**:
1. Complete Scenario 1 (start visit)
2. Click "Visit Attachment" area
3. Choose "Camera" or "Gallery"
4. Select/take a photo
5. Click "General Attachments" area
6. Choose "Camera" or "Gallery"
7. Select/take a photo

**Expected Results**:
- ✅ Visit Attachment shows selected image preview
- ✅ General Attachment shows selected image preview
- ✅ Can remove attachments by clicking X
- ✅ Can add multiple attachments

## 🐛 Debug Output Verification

When you open the form, check console output:

```
=== Form.io Record Fields ===
Field: customerLocation = 27.1613399,31.185234
Field: visitType = Regular Visit
Field: visitStatus = Planned
Field: customer = beyti test loc
Field: period = Period 06-2026
Field: indebtedness = 3278264
Field: customerTotalVisits = 7
... (more fields)
=== End Form.io Fields ===
```

**Verify**:
- ✅ `customerLocation` field exists and has "lat,long" format
- ✅ Visit date field exists (check exact field name)
- ✅ All expected fields are present

## 📱 Real Device Testing Tips

### Android
1. Enable Developer Options on device
2. Enable USB Debugging
3. Connect device via USB
4. Run: `flutter devices` to verify device detected
5. Run: `flutter run`

### iOS
1. Connect iPhone via USB
2. Trust computer when prompted
3. Open Xcode → Window → Devices and Simulators
4. Verify device appears
5. Run: `flutter run`

### Location Testing Tricks

**To test distance validation**:
1. Option A: Walk away from customer location
2. Option B: Use GPS spoofing app on Android
3. Option C: Temporarily change max distance in code for testing:
   ```dart
   if (distance > 3000) { // Changed from 300 to 3000
   ```

**To test date validation**:
1. Temporarily modify date check in code:
   ```dart
   // Comment out the date validation for testing
   // if (!visitDateOnly.isAtSameMomentAs(todayDateOnly)) {
   //   if (mounted) {
   //     _showErrorSnackBar(context.tr('error_visit_date_invalid'));
   //   }
   //   return;
   // }
   ```

## 📊 Field Validation Checklist

### Read-Only Fields (Always Disabled)
- [x] Visit Status
- [x] Visit Date
- [x] Customer
- [x] Period
- [x] Customer Balance
- [x] Collection Time
- [x] Visit End Date
- [x] Visit Duration
- [x] Customer Total Visits

### Enabled Before Visit Starts
- [x] Visit Type (Always enabled)

### Enabled After Visit Starts
- [x] Visit Time (Auto-filled)
- [x] Amount Collected
- [x] Additional Notes
- [x] Additional Visit Type
- [x] Collector (if haveMoney == true)
- [x] Visit Attachments
- [x] General Attachments
- [x] Save button
- [x] Submit button

### Auto-Filled Fields
- [x] Visit Time → Current time when visit starts
- [x] Collection Time → When amount is collected
- [x] Visit End Date → When visit ends
- [x] Visit Duration → Calculated from start to end

## 🎯 Success Criteria

### Visual Layout
- [ ] Start Visit button at top (green)
- [ ] All fields in correct order
- [ ] Additional Visit Information in card/container
- [ ] General Attachments in card/container
- [ ] Save and Submit buttons at bottom

### Functionality
- [ ] GPS validation works
- [ ] Distance calculation accurate
- [ ] Date validation works
- [ ] Visit starts successfully
- [ ] Fields enable/disable correctly
- [ ] Attachments can be added
- [ ] Collector shows conditionally

### Edge Cases
- [ ] No GPS permission → Error shown
- [ ] GPS disabled → Error shown
- [ ] Distance > 300m → Error shown
- [ ] Wrong date → Error shown
- [ ] Customer location missing → Error shown
- [ ] Invalid location format → Error shown

## 🔍 If Something Goes Wrong

### Visit Date Not Showing
1. Check console debug output for field name
2. Check if date field exists in Form.io response
3. Add field name to date detection logic

### GPS Not Working
1. Verify platform permissions added correctly
2. Check device location services enabled
3. Check app has permission granted
4. Try on different device
5. Check console for error messages

### Start Visit Button Not Working
1. Check console for error messages
2. Verify GPS validation logic
3. Check `customerLocation` field format
4. Verify distance calculation

### Fields Not Enabling After Start
1. Check `_isVisitStarted` state variable
2. Check `setState()` is called correctly
3. Verify button `enabled` properties

## 📞 Need Help?

1. Check `IMPLEMENTATION_STATUS.md` for detailed status
2. Look at debug output in console
3. Check field names in Form.io response
4. Verify all dependencies installed: `flutter pub get`
5. Clean and rebuild: `flutter clean && flutter pub get && flutter run`

# Multi-Select Attachments Feature

## ✅ Changes Made

### 1. AttachmentWidget - Multi-Select Support
**File:** `lib/core/Widget/attachment_widget.dart`

#### New Features:
- ✅ **Added "Select Multiple Images" option** in the bottom sheet
- ✅ **New `_pickMultipleImages()` method** using `pickMultiImage()`
- ✅ **Max files limit enforcement** with user feedback
- ✅ **Snackbar notifications** for success, errors, and limits

#### User Experience Improvements:
1. **Three selection options:**
   - 📷 Take Photo (camera)
   - 🖼️ Select Image (single from gallery)
   - 🖼️🖼️ **Select Multiple Images (NEW)** (multi-select from gallery)
   - ❌ Cancel

2. **Smart File Limit Handling:**
   - If `maxFiles` is set and user tries to exceed it:
     - Shows "Maximum X files allowed" message
     - Allows partial import (takes first N allowed files)
     - Shows "Added X of Y images" message

3. **User Feedback:**
   - ✅ Green snackbar: "Added X images" (success)
   - 🟠 Orange snackbar: Max files reached or partial import
   - 🔴 Red snackbar: Error messages

#### Code Changes:

```dart
// NEW METHOD: Multi-select from gallery
Future<void> _pickMultipleImages() async {
  final List<XFile> images = await _picker.pickMultiImage(
    maxWidth: 1920,
    maxHeight: 1080,
    imageQuality: 85,
  );
  
  // Handles maxFiles limit
  // Provides user feedback
  // Adds all selected files at once
}

// UPDATED METHOD: Enhanced single image picker
Future<void> _pickImage(ImageSource source) async {
  // Now checks maxFiles limit
  // Shows error if limit exceeded
}
```

---

### 2. Localization Updates

#### English (en.json)
```json
{
  "select_image": "Select Image",
  "select_multiple_images": "Select Multiple Images",  // NEW
  "take_photo": "Take Photo",
  "cancel": "Cancel"
}
```

#### Arabic (ar.json)
```json
{
  "select_image": "اختيار صورة",
  "select_multiple_images": "اختيار صور متعددة",  // NEW
  "take_photo": "التقاط صورة",
  "cancel": "إلغاء"
}
```

---

## 🎯 How It Works

### User Flow:

1. **User clicks "Add Attachment" button**
   → Bottom sheet appears with 4 options

2. **User selects "Select Multiple Images"**
   → Device gallery opens with multi-select enabled

3. **User selects 5 images**
   → All 5 images are imported at once
   → Shows "Added 5 images" snackbar

4. **Max Files Example (maxFiles: 10):**
   - User already has 7 attachments
   - Tries to add 5 more images
   - Widget only adds 3 (to reach max of 10)
   - Shows: "Added 3 of 5 images (max 10 files allowed)"

### Technical Details:

```dart
// Multi-select returns List<XFile>
final List<XFile> images = await _picker.pickMultiImage(
  maxWidth: 1920,    // Compress width
  maxHeight: 1080,   // Compress height  
  imageQuality: 85,  // 85% quality (balance size/quality)
);

// Convert XFile to File
List<File> newFiles = images.map((xFile) => File(xFile.path)).toList();

// Add to existing attachments
widget.onAttachmentsChanged([...widget.attachments, ...newFiles]);
```

---

## 🧪 Testing

### Test Cases:

1. **✅ Basic Multi-Select:**
   - Click "Select Multiple Images"
   - Select 3 images
   - Verify all 3 appear in grid
   - Check success snackbar

2. **✅ No Max Limit:**
   - Widget without `maxFiles` parameter
   - Select 10+ images
   - Verify all are added

3. **✅ With Max Limit (e.g., maxFiles: 5):**
   - Start with 0 attachments
   - Select 3 images → All added ✅
   - Select 3 more images → Only 2 added (total = 5) ⚠️
   - Check "Added 2 of 3" snackbar

4. **✅ Max Limit Reached:**
   - Already have 5/5 attachments
   - Try to add more
   - Check "Maximum 5 files allowed" snackbar

5. **✅ Single Select Still Works:**
   - Click "Select Image" (single)
   - Pick 1 image
   - Verify it's added

6. **✅ Camera Still Works:**
   - Click "Take Photo"
   - Capture image
   - Verify it's added

7. **✅ Delete Functionality:**
   - Add multiple images
   - Click X on any image
   - Verify it's removed

---

## 📊 Benefits

### User Benefits:
- ⚡ **Faster:** Select 10 images at once instead of one by one
- 👍 **Easier:** Native gallery multi-select UI (familiar)
- 📱 **Less taps:** One action vs 10+ taps

### Developer Benefits:
- ✅ **Single method call:** `pickMultiImage()` handles everything
- ✅ **Same compression:** Consistent image quality
- ✅ **Smart limits:** Automatic maxFiles enforcement
- ✅ **User feedback:** Built-in snackbars

### Performance:
- Images compressed to max 1920x1080 at 85% quality
- Typical size: ~200-500KB per image
- Multi-select doesn't load all at once (lazy loaded by gallery)

---

## 🔧 Configuration

The `AttachmentWidget` already supports an optional `maxFiles` parameter:

```dart
// Unlimited attachments
AttachmentWidget(
  label: "General Attachments",
  attachments: _generalAttachments,
  onAttachmentsChanged: (files) => setState(() => _generalAttachments = files),
)

// Limited to 5 attachments
AttachmentWidget(
  label: "Visit Photos",
  attachments: _visitPhotos,
  onAttachmentsChanged: (files) => setState(() => _visitPhotos = files),
  maxFiles: 5,  // Max 5 photos
)
```

---

## 🎨 UI/UX

### Bottom Sheet Options:
```
┌─────────────────────────────────┐
│  📷  Take Photo                 │
├─────────────────────────────────┤
│  🖼️  Select Image               │
├─────────────────────────────────┤
│  🖼️🖼️  Select Multiple Images   │  ← NEW
├─────────────────────────────────┤
│  ❌  Cancel                      │
└─────────────────────────────────┘
```

### Snackbar Examples:

**Success:**
```
┌──────────────────────────────┐
│ ✅ Added 5 images            │
└──────────────────────────────┘
```

**Partial Import:**
```
┌──────────────────────────────────────────┐
│ ⚠️ Added 3 of 5 images                   │
│   (max 10 files allowed)                │
└──────────────────────────────────────────┘
```

**Limit Reached:**
```
┌──────────────────────────────┐
│ 🚫 Maximum 5 files allowed   │
└──────────────────────────────┘
```

---

## 🚀 Usage in Your App

### General Attachments (Unlimited):
```dart
AttachmentWidget(
  label: context.tr("general_attachment"),
  attachments: _formState.generalAttachments,
  onAttachmentsChanged: (files) {
    setState(() => _formState.generalAttachments = files);
  },
)
```

### Additional Visit Attachments (Limited):
```dart
AttachmentWidget(
  label: "Visit Attachments",
  attachments: entry.attachments,
  onAttachmentsChanged: (files) {
    setState(() => entry.attachments = files);
  },
  maxFiles: 5,  // Limit each visit to 5 photos
)
```

---

## 📝 Notes

1. **Platform Support:**
   - ✅ Android: Native multi-select picker
   - ✅ iOS: Native multi-select picker
   - ⚠️ Camera always single shot (hardware limitation)

2. **Image Quality:**
   - Original images can be 5-20MB
   - Compressed to ~200-500KB (saves upload time/bandwidth)
   - Quality still excellent for documentation

3. **Error Handling:**
   - Permission denied → Shows error snackbar
   - No images selected → No action (graceful)
   - Picker cancelled → No error shown

4. **Backward Compatible:**
   - Single select still available
   - Camera functionality unchanged
   - Existing code works as before

---

## ✅ Summary

**What Changed:**
- ✅ Added multi-select option in bottom sheet
- ✅ New `_pickMultipleImages()` method
- ✅ Smart maxFiles limit handling
- ✅ User feedback with snackbars
- ✅ Translations for English and Arabic

**Impact:**
- 📈 Much faster bulk photo uploads
- 👍 Better user experience
- ✅ Maintains all existing functionality
- 🎯 Works seamlessly with your form upload system

**Compatible With:**
- ✅ Your existing attachment upload API
- ✅ General attachments section
- ✅ Additional visits attachments
- ✅ All form validation logic

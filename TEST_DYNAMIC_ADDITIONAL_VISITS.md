# 🧪 Test Dynamic Additional Visits - Complete Guide

## Quick Test (Do This Now!)

### 1. Hot Restart
```
Press 'R' in terminal
```

### 2. Start Visit
- Click **"Start Visit"** button (top, green)
- Wait for success message
- Form fields become enabled

### 3. Scroll to "ADDITIONAL VISIT INFORMATION"
- Scroll down past Amount Collected, Collection Time, etc.
- Find the section header with **green ➕ icon** on the right

### 4. Add First Additional Visit
- Click the **green ➕ icon** (top-right of header)
- **Card #1 appears** with:
  - Title: "Additional Visit #1"
  - Red 🗑️ delete button
  - Additional Visit Type dropdown
  - (Collector field may appear based on selection)
  - Visit Attachment section

### 5. Fill Card #1
- Select **Additional Visit Type** from dropdown
- If collector field appears, enter amount: `50`
- **Check Total Amount** field (below, after General Attachments)
  - Should show: Main Amount + 50

### 6. Add Second Additional Visit
- Scroll to bottom of section
- Click **"➕ Add Additional Visit"** button
- **Card #2 appears** below Card #1

### 7. Fill Card #2
- Select Visit Type
- Enter collector: `30`
- **Check Total Amount** → Should update to: Main + 50 + 30

### 8. Add Third Additional Visit
- Click **"➕ Add Additional Visit"** button again
- **Card #3 appears**
- Enter collector: `20`
- **Check Total Amount** → Main + 50 + 30 + 20

### 9. Delete Middle Card
- Click **🗑️ on Card #2**
- **Card #2 removed**
- Remaining: Card #1, Card #3 (still numbered #1, #3)
- **Check Total Amount** → Should update: Main + 50 + 20

### 10. Delete All Cards
- Click 🗑️ on Card #1
- Click 🗑️ on Card #3
- **All cards removed**
- Only section header remains with ➕ icon
- **Check Total Amount** → Should show: Main Amount only

---

## Expected Console Output

### Adding Entries:
```
➕ Added additional visit #1
💰 Total Amount Calculated: 100.0 + 0.0 (1 entries) = 100.0

➕ Added additional visit #2
💰 Total Amount Calculated: 100.0 + 50.0 (2 entries) = 150.0

➕ Added additional visit #3
💰 Total Amount Calculated: 100.0 + 80.0 (3 entries) = 180.0
```

### Deleting Entries:
```
🗑️ Deleted additional visit, remaining: 2
💰 Total Amount Calculated: 100.0 + 50.0 (2 entries) = 150.0

🗑️ Deleted additional visit, remaining: 1
💰 Total Amount Calculated: 100.0 + 0.0 (1 entries) = 100.0
```

---

## Visual Checklist

### Section Header:
- [ ] Text: "ADDITIONAL VISIT INFORMATION"
- [ ] Green ➕ icon on right (if visit started)
- [ ] Gray ➕ icon (if visit not started)
- [ ] No overflow or text cutoff

### Card #1:
- [ ] Title: "Additional Visit #1"
- [ ] Red 🗑️ delete button on right
- [ ] Dropdown: "Additional Visit Type *"
- [ ] Collector field (if visit type has `haveMoney = true`)
- [ ] Visit Attachment section
- [ ] Card has 2px border
- [ ] Card background is white/surface color

### Adding Cards:
- [ ] Click ➕ → New card appears immediately
- [ ] Cards are numbered sequentially (#1, #2, #3...)
- [ ] Each card has its own fields
- [ ] Each card can select different visit types
- [ ] Bottom "➕ Add Additional Visit" button appears

### Deleting Cards:
- [ ] Click 🗑️ → Card removes immediately
- [ ] Remaining cards stay (no re-rendering issues)
- [ ] Total Amount recalculates automatically
- [ ] No console errors

### Total Amount:
- [ ] Updates when Main Amount changes
- [ ] Updates when any Collector amount changes
- [ ] Updates when card is deleted
- [ ] Shows 2 decimal places (e.g., 150.00)
- [ ] Shows 0.00 if all fields empty

---

## Test Scenarios

### Scenario 1: Basic Add/Delete Flow
**Steps:**
1. Start Visit
2. Add 3 cards
3. Fill collectors: 50, 30, 20
4. Check Total: 100 + 50 + 30 + 20 = 200
5. Delete card #2
6. Check Total: 100 + 50 + 20 = 170

**Expected:**
- ✅ Cards add/delete smoothly
- ✅ Total updates correctly
- ✅ No console errors

### Scenario 2: Conditional Collector Field
**Steps:**
1. Start Visit
2. Add 1 card
3. Select Visit Type with `haveMoney = true`
4. **Check:** Collector field appears
5. Change to Visit Type with `haveMoney = false`
6. **Check:** Collector field disappears
7. **Check:** Total = Main Amount only

**Expected:**
- ✅ Field shows/hides correctly
- ✅ Total updates when field disappears
- ✅ No errors when field hidden

### Scenario 3: Try Add Before Start Visit
**Steps:**
1. Hot Restart (don't start visit)
2. Scroll to Additional Visit section
3. Try to click ➕ icon

**Expected:**
- ✅ Icon is gray (disabled)
- ✅ Nothing happens when clicked
- OR
- ✅ Error message: "Please start the visit first"

### Scenario 4: Many Cards (10+)
**Steps:**
1. Start Visit
2. Add 10 cards rapidly
3. Scroll through all cards
4. Delete all cards one by one

**Expected:**
- ✅ All cards render without lag
- ✅ Scrolling is smooth
- ✅ Deletion doesn't freeze app
- ✅ Memory doesn't spike

### Scenario 5: Empty Collectors
**Steps:**
1. Start Visit
2. Main Amount: 100
3. Add 3 cards
4. Leave all collectors empty
5. Check Total

**Expected:**
- ✅ Total shows: 100.00
- ✅ No errors about parsing empty strings
- ✅ Empty fields treated as 0

### Scenario 6: Decimal Amounts
**Steps:**
1. Start Visit
2. Main Amount: 100.50
3. Add card #1, Collector: 25.75
4. Add card #2, Collector: 10.25
5. Check Total

**Expected:**
- ✅ Total shows: 136.50
- ✅ Decimal places preserved
- ✅ Proper rounding if needed

### Scenario 7: Delete All Then Re-add
**Steps:**
1. Add 3 cards
2. Delete all 3 cards
3. Add 2 new cards
4. Check numbering

**Expected:**
- ✅ New cards start at #1, #2 (not #4, #5)
- ✅ No leftover state from deleted cards
- ✅ Total calculation still works

---

## Common Issues & Solutions

### Issue 1: ➕ Icon Not Showing
**Cause:** Visit not started  
**Solution:** Click "Start Visit" button first

### Issue 2: Can't Click Add Button
**Cause:** Visit not started  
**Solution:** Start visit first, button should turn green

### Issue 3: Collector Field Not Showing
**Cause:** Selected Visit Type has `haveMoney = false`  
**Solution:** Select different visit type with `haveMoney = true`

### Issue 4: Total Not Updating
**Cause:** Listener not attached (shouldn't happen)  
**Solution:** Hot restart, if persists, check console for errors

### Issue 5: Card Numbering Wrong After Delete
**Cause:** Using list index instead of entry ID  
**Solution:** Already handled correctly in implementation

### Issue 6: Overflow Error
**Cause:** Text too wide for Row  
**Solution:** ✅ Already fixed with Expanded widget

---

## Performance Benchmarks

| Action | Expected Time |
|--------|---------------|
| Add card | < 100ms |
| Delete card | < 100ms |
| Total calculation | < 50ms |
| Render 10 cards | < 500ms |
| Scroll through 20 cards | Smooth (60fps) |

---

## Edge Cases Covered

✅ **No cards**: Section empty, just header  
✅ **1 card**: Works normally  
✅ **10+ cards**: Scrollable, no lag  
✅ **Delete all**: Can remove all entries  
✅ **Empty amounts**: Treated as 0.00  
✅ **Decimal amounts**: Proper precision  
✅ **Re-add after delete**: Clean state  
✅ **Before visit start**: Button disabled  
✅ **Conditional fields**: Show/hide correctly  
✅ **Memory cleanup**: Controllers disposed  

---

## Files to Check

1. **forms_check_list.dart** - Main implementation
2. **Console output** - Debug messages
3. **Total Amount field** - Auto-calculation
4. **Additional Visit section** - Dynamic cards

---

## Success Criteria

✅ Can add unlimited cards  
✅ Can delete any card  
✅ Total calculates correctly  
✅ No overflow errors  
✅ No console errors  
✅ Smooth performance  
✅ Clean UI/UX  

**If all tests pass → Feature is complete!** 🎉

# 🧪 Testing Guide - Complete Flow with Prompt Page

## ✅ Quick Test Script

### Test the Complete Flow (5 minutes)

```bash
# 1. Make sure backend is running
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
lsof -i :8080  # Should show node process

# If not running:
./fix-backend.sh

# 2. Open browser
open http://localhost:3003/
```

---

## 📋 Step-by-Step Testing

### Test 1: File Upload → Prompt → Dashboard Flow

#### Step 1: Landing Page (Screen 1)
```
✅ What to see:
  • Title: "AI KPI Dashboard App"
  • Tagline: "Transform your data into actionable insights"
  • Button: "Generate Dashboard"
  
✅ What to do:
  • Click "Generate Dashboard"
```

#### Step 2: Data Source Page (Screen 2)
```
✅ What to see:
  • Three tabs: Database | API | Upload File
  • Upload File tab with drop zone
  
✅ What to do:
  • Click "Upload File" tab
  • Click "Select File" or drag & drop
  • Choose: dashboard_kpi_2026.xlsx
  
✅ What to expect:
  • Progress bar shows 0% → 100%
  • Green success banner appears
  • Message: "File uploaded successfully! Now describe your KPI requirements"
  • Auto-redirects after 1.5 seconds
```

#### Step 3: KPI Input/Prompt Page (Screen 3) ⭐ KEY SCREEN
```
✅ What to see:
  • Green banner at top: "✅ Data Source Connected"
  • File name: "dashboard_kpi_2026.xlsx • Processed & Ready"
  • Title: "Describe Your Dashboard Requirements"
  • Subtitle: "Your file has been uploaded. Now tell us what..."
  • Large text area with contextual placeholder
  • Three buttons: "Generate Dashboard", "Refine", "Clear Input"
  • Three sample prompt cards below
  
✅ What to do:
  • Type in text area:
    "Show me total revenue by region, top 5 products by sales, 
     monthly trend analysis, and customer distribution"
  
✅ Optional - Test Refine:
  • Click "Refine" button
  • Watch AI improve the text
  • See loading state
  
✅ What to do next:
  • Click "Generate Dashboard"
  • Toast appears: "Generating dashboard with your requirements..."
```

#### Step 4: Dashboard Page (Screen 4)
```
✅ What to see:
  • Header shows your requirements
  • Summary section with data insights
  • KPI cards with actual numbers from file
  • Multiple charts (line, bar, pie)
  • Data table preview
  • Collaboration buttons (Share, Export, Embed)
  
✅ What to verify:
  • Data matches your XLSX file
  • Charts show real data (not demo)
  • Summary mentions correct row count
  • KPIs show actual totals/averages
```

---

## 🎯 Specific Things to Check

### On KPI Input Page:

#### ✅ Banner Verification
```
Should show:
┌─────────────────────────────────────────────────────┐
│ 🟢 Data Source Connected          [Change Source]  │
│ File: dashboard_kpi_2026.xlsx • Processed & Ready  │
└─────────────────────────────────────────────────────┘

✅ Check:
  • Green background/border
  • File name matches uploaded file
  • "Processed & Ready" status shown
  • "Change Source" button works (goes back to upload)
```

#### ✅ Title Verification
```
Should show:
  "Describe Your Dashboard Requirements"
  (not "Describe your KPIs")

✅ This proves file context is detected!
```

#### ✅ Placeholder Verification
```
Should show:
  "Example: Show me total revenue, top 5 products by sales..."
  (not the generic SaaS placeholder)

✅ This proves contextual placeholder is working!
```

#### ✅ Generate Button
```
When clicked:
  • Should NOT show error if text is empty
  • Should show toast "Generating dashboard..."
  • Should navigate to dashboard
  • Should pass BOTH file data AND user requirements
```

---

## 🐛 Common Issues & Fixes

### Issue 1: Goes Directly to Dashboard After Upload
```
❌ Problem: Skips KPI Input page
✅ Fix: Check DataSourcePage.tsx line 147
      Should call: onNavigate('input')
      NOT: onNavigate('dashboard', {...})
```

### Issue 2: KPI Page Doesn't Show File Info
```
❌ Problem: Green banner not showing
✅ Fix: Check dataSources array is populated
      console.log(dataSources) on KPI page
      Should have: type: 'file', dashboardData: {...}
```

### Issue 3: Dashboard Shows Demo Data
```
❌ Problem: Not using uploaded file data
✅ Fix: Check handleGenerate() in KPIInputPage
      Should find: uploadedSource.dashboardData
      Should pass it to dashboard
```

### Issue 4: Backend Not Processing File
```
❌ Problem: Upload succeeds but no data
✅ Fix: Check backend logs:
      tail -f backend.log
      Should see: "XLSX Processing: X rows, Y columns"
```

---

## 🔍 Debug Checklist

### Frontend Console (F12):
```javascript
// After file upload, check:
console.log('Data sources:', dataSources);
// Should show:
// [{ id: '...', type: 'file', fileName: '...', dashboardData: {...} }]

// On KPI page, check:
console.log('Has uploaded data:', dataSources.some(ds => ds.type === 'file'));
// Should show: true

// When clicking Generate, check:
console.log('Navigating with:', { dashboard, userInput });
// Should show both properties
```

### Backend Logs:
```bash
tail -f backend.log

# Should see:
Processing file: dashboard_kpi_2026.xlsx (45231 bytes)
Using JavaScript-based processing (no AI required)
XLSX Processing: 245 rows, 6 columns
Headers: [ 'Month', 'Revenue', ... ]
Analyzing 6 columns from 245 rows
...
Generated 3 KPI cards
```

---

## ✅ Success Criteria

The flow is working correctly if:

1. ✅ Upload redirects to KPI Input (not dashboard)
2. ✅ KPI page shows green "connected" banner
3. ✅ Banner displays uploaded file name
4. ✅ Title says "Describe Your Dashboard Requirements"
5. ✅ User can type requirements
6. ✅ Generate button works
7. ✅ Dashboard shows user's requirements at top
8. ✅ Dashboard uses actual file data (not demo)
9. ✅ KPI values match file calculations
10. ✅ Charts display real data points

---

## 🎬 Video Walkthrough Script

If recording a demo:

```
"Hi, let me show you the AI KPI Dashboard flow.

1. [Landing] I'm on the landing page. Click 'Generate Dashboard'.

2. [Upload] Now I'm on the data source page. I'll upload my Excel file.
   [Drag file] See the upload progress... Done!

3. [Prompt] ⭐ THIS IS THE KEY SCREEN! 
   Notice it didn't go straight to the dashboard.
   Instead, it's asking me what I want to see from my data.
   
   See the green banner? It shows my file is connected and processed.
   
   Now I'll describe what I want:
   [Type] "Show me total revenue by region, top 5 products, and monthly trends"
   
   I can click Refine to improve my text, or go straight to Generate.
   [Click Generate]

4. [Dashboard] And here's my personalized dashboard!
   - See my requirements at the top
   - KPI cards show real totals from my file
   - Charts display actual data
   - Everything is based on what I asked for!

That's the complete flow: Upload → Describe → Generate!"
```

---

## 📊 Test Data

### Sample Requirements to Try:

```
1. Basic:
"Show me total revenue and number of orders"

2. Detailed:
"Show me revenue breakdown by product category, 
top 10 customers by purchase amount, monthly sales trend, 
and regional performance comparison with average order value"

3. Time-based:
"Analyze last quarter's performance: revenue growth, 
new vs returning customers, and conversion rate trends"

4. Comparative:
"Compare North and South region performance in terms of 
revenue, customer count, and average order value"
```

---

## 🎉 Final Verification

Run through complete flow one more time:

```
1. Open http://localhost:3003/
2. Click "Generate Dashboard"
3. Upload dashboard_kpi_2026.xlsx
4. ✅ See KPI Input page (not dashboard!)
5. ✅ See green banner with file info
6. Type: "Show me total revenue and top products"
7. Click "Generate Dashboard"
8. ✅ See dashboard with your requirements
9. ✅ Verify data matches XLSX file

SUCCESS! The flow is complete! 🎊
```

---

**Test Status:** ✅ Ready for Testing
**Expected Duration:** 5 minutes per complete flow
**Success Rate:** Should be 100% after fixes applied

The KPI Prompt page is now properly integrated into the flow! 🚀

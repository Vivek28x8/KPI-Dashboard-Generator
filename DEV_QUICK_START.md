# 🚀 Developer Quick Start Guide

**For:** New developer taking over the project  
**Time to read:** 5 minutes  
**Time to setup:** 10 minutes

---

## ⚡ TL;DR

```bash
# 1. Install dependencies
cd backend && npm install && cd ..
npm install

# 2. Setup environment
cd backend
echo "GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM" > .env
echo "PORT=5000" >> .env

# 3. Start backend (Terminal 1)
npm run dev

# 4. Start frontend (Terminal 2 - from root)
cd ..
npm run dev

# 5. Open browser
# http://localhost:5173
```

---

## 📚 Must-Read Documents (in order)

1. **`DEVELOPER_HANDOFF.md`** ⭐ (20 min)
   - Complete explanation of how everything works
   - Backend + Frontend architecture
   - API endpoints
   - Data flow

2. **`VISUAL_ARCHITECTURE.md`** (5 min)
   - Quick visual diagrams
   - System overview
   - Component hierarchy

3. **`GEMINI_INTEGRATION_GUIDE.md`** (10 min)
   - How AI refine button works
   - Gemini API setup
   - Testing instructions

4. **`QUICK_REFERENCE.md`** (2 min)
   - Quick commands
   - Troubleshooting

---

## 🎯 What This Project Does

1. User uploads a file (CSV, Excel, JSON, PDF, Word, Text)
2. User describes what they want: "Show January to March data"
3. AI (Gemini) improves their description
4. Backend processes file and filters data
5. Frontend displays beautiful dashboard with charts

---

## 🏗️ Technology Stack

**Frontend:**
- React 18 + TypeScript
- Vite (build tool)
- Tailwind CSS (styling)
- Recharts (charts)
- Radix UI (components)

**Backend:**
- Node.js + Express
- Multer (file upload)
- csv-parser, xlsx (file parsing)
- Google Gemini AI (text refinement)

---

## 📂 Important Files

### Frontend Files (You'll Edit Most)
```
src/
├── App.tsx                      ← Main router
├── components/
│   ├── DataSourcePage.tsx       ← File upload page
│   ├── KPIInputPage.tsx         ← User input + Refine button
│   └── DashboardPage.tsx        ← Display dashboard
└── services/
    └── api.ts                   ← Backend API calls
```

### Backend Files (Logic is Here)
```
backend/src/
├── server.js                    ← Start server
├── routes/
│   ├── uploadRoute.js           ← File upload endpoints
│   └── refineRoute.js           ← AI refine endpoint
├── services/
│   ├── analysis/
│   │   └── refineGemini.js      ← Gemini AI
│   ├── rangeFilter.js           ← Date filtering
│   └── dashboard/
│       └── jsGenerator.js       ← Generate charts
```

---

## 🔑 Key Concepts

### 1. No Database
- Files uploaded to `backend/uploads/`
- Processed immediately
- Deleted after processing
- Dashboard returned as JSON
- Frontend stores in React state

### 2. How Frontend Calls Backend
```typescript
// src/services/api.ts
const response = await fetch('http://localhost:5000/api/upload', {
  method: 'POST',
  body: formData
});
const data = await response.json();
```

### 3. How Backend Processes Files
```javascript
// backend/src/routes/uploadRoute.js
router.post("/upload", upload.single("file"), async (req, res) => {
  const file = req.file;  // Multer saves to uploads/
  const data = parseFile(file);  // csv-parser or xlsx
  const dashboard = generateDashboard(data);  // jsGenerator
  fs.unlinkSync(file.path);  // Delete file
  res.json({ dashboard });  // Return JSON
});
```

### 4. How AI Refine Works
```javascript
// User types: "show me revanue"
// Clicks "Refine" button
// Frontend calls: POST /api/refine
// Backend calls: Gemini API
// Gemini returns: "Show revenue performance..."
// Frontend updates input field
```

---

## 🧪 How to Test

### Test 1: Basic Upload
1. Start both servers
2. Open http://localhost:5173
3. Click "Generate Dashboard"
4. Upload `sample-data.csv`
5. Click "Continue"
6. Click "Generate Dashboard"
7. See dashboard with charts ✅

### Test 2: AI Refine
1. On KPI Input page
2. Type: "show me revanue data"
3. Click "Refine" button
4. Text changes to: "Show revenue performance..."
5. Click "Generate Dashboard" ✅

### Test 3: Date Filtering
1. Upload `sample-data.csv` (has 12 months)
2. Type: "Show January to March"
3. Click "Generate Dashboard"
4. Charts show only 3 months of data ✅

---

## 🐛 Common Issues

### Issue: Backend won't start
**Error:** `Error: Cannot find module '@google/generative-ai'`
```bash
cd backend
npm install
```

### Issue: "CORS Error" in browser
**Error:** `Access-Control-Allow-Origin`
**Check:** `backend/src/server.js` has `app.use(cors())`

### Issue: "API key invalid"
**Check:** `backend/.env` has `GEMINI_API_KEY=...`

### Issue: File upload doesn't work
**Check:** `backend/uploads/` directory exists
```bash
mkdir -p backend/uploads
```

---

## 📝 Make Your First Change

### Task: Change Dashboard Title

**Frontend:**
```typescript
// src/components/DashboardPage.tsx
// Line 441
<h1 className="text-2xl font-bold">Dashboard Overview</h1>

// Change to:
<h1 className="text-2xl font-bold">My Custom Dashboard</h1>
```

**See change:**
- Save file
- Vite auto-reloads
- Refresh browser
- Title changed ✅

---

## 🔍 Understanding the Code

### How a Chart is Rendered

**Backend generates:**
```javascript
{
  type: 'line',
  title: 'Revenue Trend',
  data: [
    { month: 'Jan', revenue: 1000 },
    { month: 'Feb', revenue: 1500 }
  ]
}
```

**Frontend renders:**
```typescript
{chart.type === 'line' && (
  <LineChart data={chart.data}>
    <Line dataKey="revenue" />
  </LineChart>
)}
```

---

## 🎓 Next Steps

### Week 1: Understand Current Code
- [ ] Read `DEVELOPER_HANDOFF.md`
- [ ] Run the project locally
- [ ] Upload a test file
- [ ] Debug with console.log()
- [ ] Make small UI changes

### Week 2: Make Enhancements
- [ ] Add a new chart type
- [ ] Improve AI prompts
- [ ] Add error handling
- [ ] Write tests

### Future: Production Features
See `AI_KPI_DASHBOARD_IMPLEMENTATION_ANALYSIS.md` for:
- Database integration
- User authentication
- Dashboard sharing
- Export to PDF
- Real-time updates

---

## 🛠️ Development Workflow

```
1. Make changes to code
   ↓
2. Save file
   ↓
3. Vite/Nodemon auto-reloads
   ↓
4. Check browser/terminal for errors
   ↓
5. Test the change
   ↓
6. Commit to git
```

---

## 📞 Getting Help

**Stuck?**
1. Check browser console (F12)
2. Check backend terminal logs
3. Read error messages carefully
4. Search docs for keywords

**Documentation:**
- Architecture: `DEVELOPER_HANDOFF.md`
- Visual guide: `VISUAL_ARCHITECTURE.md`
- AI setup: `GEMINI_INTEGRATION_GUIDE.md`
- Quick commands: `QUICK_REFERENCE.md`

---

## ✅ Checklist

Before you start coding:
- [ ] Both servers running (frontend + backend)
- [ ] No errors in terminal
- [ ] Browser opens to http://localhost:5173
- [ ] Can upload sample-data.csv
- [ ] Dashboard displays correctly
- [ ] Refine button works
- [ ] Read DEVELOPER_HANDOFF.md

---

## 🎉 You're Ready!

**Remember:**
- Frontend (React) handles UI
- Backend (Express) handles logic
- They talk via REST API (HTTP)
- No database (files processed in-memory)
- AI (Gemini) improves user text

**Start with:** Read `DEVELOPER_HANDOFF.md` for complete explanation!

---

**Welcome to the team! 🚀**


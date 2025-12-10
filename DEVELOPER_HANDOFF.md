# 🏗️ AI KPI Dashboard - Developer Handoff Guide

**Project:** AI-Powered Business KPI Dashboard Generator  
**Tech Stack:** React + TypeScript (Frontend) | Node.js + Express (Backend)  
**Author:** [Your Name]  
**Date:** December 10, 2025

---

## 📋 Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [How Backend Works](#how-backend-works)
4. [How Frontend Works](#how-frontend-works)
5. [How They Connect](#how-they-connect)
6. [Data Flow](#data-flow)
7. [Quick Start](#quick-start)
8. [Key Files](#key-files)

---

## 🎯 Project Overview

### What This Does

This is an **AI-powered dashboard generator** that:
1. **Accepts file uploads** (CSV, Excel, JSON, PDF, Word, Text)
2. **Processes data** with AI (OpenAI or Gemini)
3. **Generates interactive dashboards** with charts and KPIs
4. **Allows natural language queries** (e.g., "Show revenue for January to March")

### Why I Built It This Way

- **Separation of Concerns:** Frontend handles UI, Backend handles logic
- **AI Integration:** Used both OpenAI and Gemini for flexibility
- **Real-time Processing:** No database needed - files processed on-the-fly
- **Modern Stack:** React for UI, Express for API, TypeScript for safety

---

## 🏗️ Architecture

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      FRONTEND (React)                        │
│                   http://localhost:5173                      │
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  │
│  │  Upload  │  │  Input   │  │Dashboard │  │  Charts  │  │
│  │   Page   │→ │   Page   │→ │   Page   │→ │  Display │  │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘  │
└─────────────────────────────────────────────────────────────┘
                        ↕ HTTP/REST API
┌─────────────────────────────────────────────────────────────┐
│                     BACKEND (Node.js)                        │
│                   http://localhost:5000                      │
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  │
│  │  Multer  │→ │  Parser  │→ │    AI    │→ │Dashboard │  │
│  │ (Upload) │  │(CSV/XLSX)│  │(Gemini)  │  │Generator │  │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘  │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│                   DATA STORAGE (Local)                       │
│              backend/uploads/ (temporary files)              │
└─────────────────────────────────────────────────────────────┘
```

### Tech Stack Details

**Frontend:**
```
React 18 + TypeScript
├── UI Framework: Radix UI + shadcn/ui
├── Styling: Tailwind CSS
├── Charts: Recharts
├── Build Tool: Vite
└── State: React Hooks (useState, useEffect)
```

**Backend:**
```
Node.js + Express
├── File Upload: Multer
├── CSV Parser: csv-parser
├── Excel Parser: xlsx
├── PDF Parser: pdf-parse
├── Word Parser: mammoth
├── AI: @google/generative-ai (Gemini)
└── AI Fallback: openai (OpenAI)
```

---

## 🔧 How Backend Works

### Directory Structure

```
backend/
├── src/
│   ├── server.js                 ← Main server file
│   ├── routes/
│   │   ├── uploadRoute.js        ← File upload endpoints
│   │   └── refineRoute.js        ← Text refinement endpoints
│   ├── controllers/
│   │   ├── uploadController.js   ← Upload logic
│   │   └── refineController.js   ← Refine logic
│   ├── services/
│   │   ├── analysis/
│   │   │   ├── refineGemini.js   ← Gemini AI service
│   │   │   └── refineLLM.js      ← OpenAI service
│   │   ├── dynamicDashboard.js   ← Dashboard generation
│   │   ├── promptParser.js       ← NLP parsing
│   │   ├── rangeFilter.js        ← Date filtering
│   │   └── dashboard/
│   │       └── jsGenerator.js    ← Chart generation
│   └── utils/
│       └── validation.js         ← Input validation
├── uploads/                      ← Uploaded files (temp)
└── package.json
```

### How Backend Starts

**File:** `backend/src/server.js`

```javascript
import express from "express";
import cors from "cors";
import uploadRoute from "./routes/uploadRoute.js";
import refineRoute from "./routes/refineRoute.js";

const app = express();

// 1. Enable CORS for frontend
app.use(cors());

// 2. Parse JSON requests
app.use(express.json());

// 3. Register API routes
app.use("/api", uploadRoute);
app.use("/api", refineRoute);

// 4. Start server on port 5000
app.listen(5000, () => {
  console.log('🚀 Server running on http://localhost:5000');
});
```

### Backend API Endpoints

I created 3 main endpoints:

#### 1. **POST /api/upload** - Simple File Upload
```javascript
// Purpose: Upload and immediately process file
// Input: FormData with file
// Output: Dashboard JSON

router.post("/upload", upload.single("file"), async (req, res) => {
  const file = req.file;
  
  // Parse file based on type
  if (file.ext === '.csv') {
    // Use csv-parser
  } else if (file.ext === '.xlsx') {
    // Use xlsx library
  }
  
  // Generate dashboard
  const dashboard = generateDashboard(data);
  
  // Return JSON
  res.json({ success: true, dashboard });
});
```

#### 2. **POST /api/generate-dashboard** - Smart Dashboard with User Prompt
```javascript
// Purpose: Upload file + user requirements, filter & generate
// Input: FormData with file AND prompt
// Output: Filtered dashboard JSON

router.post("/generate-dashboard", upload.single("file"), async (req, res) => {
  const file = req.file;
  const userPrompt = req.body.prompt;  // e.g., "Show January to March"
  
  // 1. Extract all data from file
  const allRows = parseFile(file);
  
  // 2. Parse user prompt for date range
  const range = parsePromptForRange(userPrompt);
  // Result: { months: [1, 2, 3], startMonthName: "January", ... }
  
  // 3. Filter data BEFORE generating dashboard
  const filteredRows = filterDataByRange(allRows, range);
  
  // 4. Generate dashboard from FILTERED data only
  const dashboard = generateDashboard(filteredRows);
  
  res.json({ success: true, dashboard, filtered: true });
});
```

#### 3. **POST /api/refine** - AI Text Refinement
```javascript
// Purpose: Improve user prompt with AI
// Input: { text: "show me revanue", aiProvider: "gemini" }
// Output: { refinedText: "Show revenue performance..." }

router.post("/refine", async (req, res) => {
  const { text, aiProvider } = req.body;
  
  // Call Gemini AI
  const refined = await refineTextWithGemini(text);
  
  res.json({ success: true, refinedText: refined });
});
```

### File Processing Pipeline

**How I process uploaded files:**

```javascript
// Step 1: Multer receives file
const storage = multer.diskStorage({
  destination: 'backend/uploads/',
  filename: `${Date.now()}-${randomId}-${originalname}`
});

// Step 2: Parse based on file type
if (ext === '.csv') {
  // CSV: Use csv-parser
  fs.createReadStream(filePath)
    .pipe(csv())
    .on('data', (row) => data.push(row))
    .on('end', () => process(data));
}

else if (ext === '.xlsx') {
  // Excel: Use xlsx library
  const workbook = xlsx.readFile(filePath);
  const sheet = workbook.Sheets[workbook.SheetNames[0]];
  const data = xlsx.utils.sheet_to_json(sheet);
}

else if (ext === '.json') {
  // JSON: Native parsing
  const content = fs.readFileSync(filePath, 'utf8');
  const data = JSON.parse(content);
}

else if (ext === '.pdf') {
  // PDF: Use pdf-parse
  const dataBuffer = fs.readFileSync(filePath);
  const pdfData = await pdfParse(dataBuffer);
  const text = pdfData.text;
}

// Step 3: Generate dashboard
const dashboard = generateDashboardFromData(data, headers);

// Step 4: Delete temporary file
fs.unlinkSync(filePath);

// Step 5: Return JSON to frontend
return { success: true, dashboard };
```

### Dashboard Generation Logic

**File:** `backend/src/services/dashboard/jsGenerator.js`

```javascript
export function generateDashboardFromData(rows, headers) {
  // 1. Analyze data structure
  const dateColumn = findDateColumn(headers);
  const numericColumns = findNumericColumns(rows, headers);
  
  // 2. Generate KPI cards (top metrics)
  const kpiCards = numericColumns.map(col => ({
    id: generateId(),
    title: col.name,
    value: calculateSum(rows, col.index),
    format: col.type  // 'currency', 'number', 'percent'
  }));
  
  // 3. Generate charts
  const charts = [];
  
  // Line chart (if has dates)
  if (dateColumn !== -1) {
    charts.push({
      type: 'line',
      title: 'Trend Over Time',
      data: aggregateByDate(rows, dateColumn, numericColumns[0])
    });
  }
  
  // Bar chart (top categories)
  const categoryColumn = findCategoryColumn(headers);
  if (categoryColumn !== -1) {
    charts.push({
      type: 'bar',
      title: 'By Category',
      data: aggregateByCategory(rows, categoryColumn)
    });
  }
  
  // Pie chart (distribution)
  charts.push({
    type: 'pie',
    title: 'Distribution',
    data: calculateDistribution(rows)
  });
  
  // 4. Return complete dashboard
  return {
    dashboard: {
      summary: generateSummary(rows),
      keyFindings: extractKeyFindings(rows),
      kpiCards: kpiCards,
      charts: charts,
      metadata: {
        generatedAt: new Date().toISOString(),
        kpiCount: kpiCards.length,
        chartCount: charts.length
      }
    }
  };
}
```

### AI Integration (Gemini)

**File:** `backend/src/services/analysis/refineGemini.js`

```javascript
import { GoogleGenerativeAI } from "@google/generative-ai";

// Initialize Gemini
const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
const model = genAI.getGenerativeModel({ model: "gemini-pro" });

export async function refineTextWithGemini(text) {
  try {
    const prompt = `
      You are a dashboard expert. Refine this prompt:
      - Fix spelling and grammar
      - Make it clear and professional
      - Keep the same meaning
      
      Input: "${text}"
      Output:
    `;
    
    const result = await model.generateContent(prompt);
    const response = await result.response;
    const refinedText = response.text().trim();
    
    return refinedText;
    
  } catch (error) {
    // Fallback to local refinement if AI fails
    return refineLocally(text);
  }
}
```

---

## 🎨 How Frontend Works

### Directory Structure

```
src/
├── App.tsx                       ← Main app router
├── components/
│   ├── LandingPage.tsx          ← Home page
│   ├── DataSourcePage.tsx       ← File upload page
│   ├── KPIInputPage.tsx         ← User prompt input
│   ├── DashboardPage.tsx        ← Dashboard display
│   ├── DrillDownPage.tsx        ← Detail view
│   ├── collaboration/           ← Share/Export features
│   └── ui/                      ← 40+ reusable components
├── services/
│   ├── api.ts                   ← Backend API client
│   └── dashboardApi.ts          ← Dashboard operations
└── styles/
    └── globals.css              ← Tailwind styles
```

### How Frontend Starts

**File:** `src/main.tsx`

```typescript
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';
import './index.css';

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
```

### Main App Component

**File:** `src/App.tsx`

```typescript
function App() {
  // State management
  const [currentScreen, setCurrentScreen] = useState<Screen>('landing');
  const [dashboardData, setDashboardData] = useState<DashboardData | null>(null);
  const [dataSources, setDataSources] = useState<DataSource[]>([]);
  
  // Navigation function
  const navigateTo = (screen: Screen, data?: any) => {
    setCurrentScreen(screen);
    if (data && screen === 'dashboard') {
      setDashboardData(data.dashboard);
    }
  };
  
  // Render based on current screen
  return (
    <div className="min-h-screen">
      {currentScreen === 'landing' && <LandingPage onNavigate={navigateTo} />}
      {currentScreen === 'datasource' && <DataSourcePage onNavigate={navigateTo} />}
      {currentScreen === 'input' && <KPIInputPage onNavigate={navigateTo} />}
      {currentScreen === 'dashboard' && <DashboardPage dashboardData={dashboardData} />}
    </div>
  );
}
```

### User Flow Through Pages

```
1. LandingPage (/)
   ↓ Click "Generate Dashboard"
   
2. DataSourcePage
   ↓ Upload file (CSV/Excel/etc.)
   ↓ File saved to state
   
3. KPIInputPage
   ↓ Enter requirements: "Show January to March"
   ↓ Click "Refine" (optional) → AI improves text
   ↓ Click "Generate Dashboard"
   
4. DashboardPage
   ↓ Displays KPIs and charts
   ↓ Can drill down into details
```

### File Upload Component

**File:** `src/components/DataSourcePage.tsx`

```typescript
export function DataSourcePage({ onNavigate }: Props) {
  const [file, setFile] = useState<File | null>(null);
  
  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const selectedFile = e.target.files?.[0];
    if (selectedFile) {
      setFile(selectedFile);
    }
  };
  
  const handleUpload = async () => {
    if (!file) return;
    
    // Upload to backend
    const response = await uploadDocument(file);
    
    if (response.success) {
      // Store file and navigate to input page
      onNavigate('input', {
        uploadedFile: file,
        dashboardData: response.dashboard
      });
    }
  };
  
  return (
    <div>
      <input type="file" onChange={handleFileChange} />
      <Button onClick={handleUpload}>Upload</Button>
    </div>
  );
}
```

### API Service

**File:** `src/services/api.ts`

I created a centralized API service for all backend calls:

```typescript
const API_BASE_URL = 'http://localhost:5000';

// Upload file and get dashboard
export async function uploadDocument(file: File): Promise<Response> {
  const formData = new FormData();
  formData.append('file', file);
  
  const response = await fetch(`${API_BASE_URL}/api/upload`, {
    method: 'POST',
    body: formData,
  });
  
  return response.json();
}

// Refine text with AI
export async function refineText(text: string): Promise<Response> {
  const response = await fetch(`${API_BASE_URL}/api/refine`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ 
      text,
      aiProvider: 'gemini',
      enhanceDashboard: true
    }),
  });
  
  return response.json();
}

// Generate dashboard with user prompt
export async function generateDashboard(file: File, prompt: string): Promise<Response> {
  const formData = new FormData();
  formData.append('file', file);
  formData.append('prompt', prompt);
  
  const response = await fetch(`${API_BASE_URL}/api/generate-dashboard`, {
    method: 'POST',
    body: formData,
  });
  
  return response.json();
}
```

### Dashboard Display

**File:** `src/components/DashboardPage.tsx`

```typescript
export function DashboardPage({ dashboardData }: Props) {
  if (!dashboardData) return <div>No data</div>;
  
  return (
    <div className="p-8">
      {/* Summary Section */}
      <Card>
        <h2>Summary</h2>
        <p>{dashboardData.summary}</p>
      </Card>
      
      {/* KPI Cards */}
      <div className="grid grid-cols-4 gap-6">
        {dashboardData.kpiCards?.map(kpi => (
          <Card key={kpi.id}>
            <div className="text-sm">{kpi.title}</div>
            <div className="text-3xl font-bold">{kpi.value}</div>
          </Card>
        ))}
      </div>
      
      {/* Charts */}
      <div className="grid grid-cols-2 gap-6">
        {dashboardData.charts.map(chart => (
          <Card key={chart.id}>
            {chart.type === 'line' && <LineChart data={chart.data} />}
            {chart.type === 'bar' && <BarChart data={chart.data} />}
            {chart.type === 'pie' && <PieChart data={chart.data} />}
          </Card>
        ))}
      </div>
    </div>
  );
}
```

---

## 🔗 How They Connect

### Connection Flow

```
FRONTEND (Port 5173)
    ↓ HTTP Request
    ↓
BACKEND (Port 5000)
    ↓ Process
    ↓ Return JSON
FRONTEND
    ↓ Display
```

### Example: File Upload Flow

**Step 1:** User clicks upload button
```typescript
// Frontend: src/components/DataSourcePage.tsx
const handleUpload = async () => {
  const formData = new FormData();
  formData.append('file', file);
  
  // Call backend API
  const response = await fetch('http://localhost:5000/api/upload', {
    method: 'POST',
    body: formData
  });
  
  const data = await response.json();
  // data = { success: true, dashboard: {...} }
};
```

**Step 2:** Backend receives request
```javascript
// Backend: backend/src/routes/uploadRoute.js
router.post("/upload", upload.single("file"), async (req, res) => {
  const file = req.file;  // File saved to uploads/
  
  // Process file
  const dashboard = await processFile(file);
  
  // Return JSON response
  res.json({ success: true, dashboard });
});
```

**Step 3:** Frontend receives response
```typescript
// Frontend: Continue in handleUpload()
if (data.success) {
  setDashboardData(data.dashboard);  // Store in state
  navigateTo('dashboard');            // Navigate to dashboard
}
```

### CORS Configuration

I enabled CORS so frontend can call backend:

```javascript
// Backend: server.js
import cors from 'cors';

app.use(cors({
  origin: 'http://localhost:5173',  // Allow frontend
  credentials: true
}));
```

### Environment Variables

**Backend:** `backend/.env`
```bash
PORT=5000
GEMINI_API_KEY=your_api_key_here
NODE_ENV=development
```

**Frontend:** `.env` (optional)
```bash
VITE_API_URL=http://localhost:5000
```

---

## 📊 Complete Data Flow

### Scenario: User Uploads CSV and Generates Dashboard

```
1. USER: Selects file (dashboard_kpi_2024.csv)
   ↓
   
2. FRONTEND: DataSourcePage.tsx
   - File saved to state
   - Navigate to KPIInputPage
   ↓
   
3. USER: Enters prompt "Show January to March"
   ↓
   
4. USER: Clicks "Refine" button (optional)
   ↓
   
5. FRONTEND → BACKEND: POST /api/refine
   Request: { text: "Show January to March" }
   ↓
   
6. BACKEND: refineGemini.js
   - Calls Gemini AI
   - Returns: "Show data for January to March period."
   ↓
   
7. FRONTEND: Updates input field with refined text
   ↓
   
8. USER: Clicks "Generate Dashboard"
   ↓
   
9. FRONTEND → BACKEND: POST /api/generate-dashboard
   FormData:
   - file: dashboard_kpi_2024.csv
   - prompt: "Show data for January to March period."
   ↓
   
10. BACKEND: uploadRoute.js
    - Receives file via Multer
    - Saves to backend/uploads/
    ↓
    
11. BACKEND: Parse file (csv-parser)
    - Reads all rows from CSV
    - Extracts headers: ["Month", "Revenue", "Users"]
    ↓
    
12. BACKEND: promptParser.js
    - Parses prompt: "January to March"
    - Returns: { months: [1, 2, 3], startMonthName: "January" }
    ↓
    
13. BACKEND: rangeFilter.js
    - Filters rows where Month IN (Jan, Feb, Mar)
    - Original: 12 rows → Filtered: 3 rows
    ↓
    
14. BACKEND: jsGenerator.js
    - Generates KPI cards from 3 rows
    - Generates charts from 3 rows
    - Creates dashboard JSON
    ↓
    
15. BACKEND: Deletes temporary file
    - fs.unlinkSync(filePath)
    ↓
    
16. BACKEND → FRONTEND: Response
    {
      success: true,
      dashboard: {
        summary: "Data for January to March...",
        kpiCards: [...],
        charts: [...]
      },
      filtered: true
    }
    ↓
    
17. FRONTEND: DashboardPage.tsx
    - Receives dashboard JSON
    - Renders KPI cards (map over kpiCards array)
    - Renders charts (Recharts components)
    ↓
    
18. USER: Sees beautiful dashboard! 🎉
```

---

## 🚀 Quick Start

### Prerequisites
```bash
Node.js v18+ installed
npm or yarn
```

### Start Backend (Terminal 1)
```bash
cd backend
npm install
cp .env.example .env
# Edit .env and add your GEMINI_API_KEY
npm run dev

# Output:
# 🚀 Server running on http://localhost:5000
```

### Start Frontend (Terminal 2)
```bash
npm install
npm run dev

# Output:
# ➜  Local:   http://localhost:5173/
```

### Test It
1. Open: http://localhost:5173
2. Click: "Generate Dashboard"
3. Upload: `sample-data.csv` (provided in root)
4. Enter: "Show January to March"
5. Click: "Generate Dashboard"
6. See: Beautiful dashboard with filtered data!

---

## 📁 Key Files Reference

### Most Important Backend Files

| File | Purpose | Lines |
|------|---------|-------|
| `server.js` | Main server setup | 58 |
| `routes/uploadRoute.js` | File upload endpoints | 367 |
| `routes/refineRoute.js` | Text refinement endpoint | 47 |
| `services/analysis/refineGemini.js` | Gemini AI integration | 180 |
| `services/dashboard/jsGenerator.js` | Dashboard generation logic | ~400 |
| `services/rangeFilter.js` | Date filtering logic | ~200 |

### Most Important Frontend Files

| File | Purpose | Lines |
|------|---------|-------|
| `App.tsx` | Main router | 72 |
| `services/api.ts` | Backend API client | 118 |
| `components/DataSourcePage.tsx` | File upload UI | ~300 |
| `components/KPIInputPage.tsx` | Prompt input + Refine button | ~500 |
| `components/DashboardPage.tsx` | Dashboard display | ~860 |

---

## 🔑 Key Concepts

### 1. **No Database**
- Files are processed in-memory
- Temporary files saved to `backend/uploads/`
- Files deleted after processing
- Dashboard data returned as JSON
- Frontend stores in React state

**Why?** Simpler for MVP, faster processing, no database setup needed.

### 2. **AI Integration**
- **Primary:** Gemini AI (free tier)
- **Fallback:** OpenAI (requires API key)
- **Local Fallback:** Basic text cleanup if both fail

**Why?** Gemini is free with generous limits, perfect for development.

### 3. **Real-time Filtering**
- Parse user prompt for date range
- Filter data BEFORE generating dashboard
- Only filtered rows used in charts
- User sees exactly what they asked for

**Why?** More accurate results, better user experience.

### 4. **Component-Based UI**
- 40+ reusable UI components (Radix UI)
- Glassmorphism design
- Tailwind CSS for styling
- Recharts for visualizations

**Why?** Fast development, consistent design, easy maintenance.

---

## 🐛 Common Issues

### Issue 1: CORS Error
**Problem:** Frontend can't call backend  
**Solution:** Check CORS is enabled in `server.js`

### Issue 2: Port Already in Use
**Problem:** Can't start server on port 5000  
**Solution:** Kill existing process or change PORT in `.env`

### Issue 3: File Upload Fails
**Problem:** File not received by backend  
**Solution:** Check Multer configuration, ensure uploads/ directory exists

### Issue 4: AI Refine Not Working
**Problem:** Refine button doesn't improve text  
**Solution:** Check GEMINI_API_KEY in `.env`, verify API key is valid

---

## 📝 Notes for Developer

### What Works Well
✅ File upload and parsing (6 formats)  
✅ AI text refinement with Gemini  
✅ Dynamic dashboard generation  
✅ Date range filtering  
✅ Beautiful UI with animations  

### What's Not Implemented Yet
❌ User authentication  
❌ Database for storing dashboards  
❌ Dashboard sharing (backend)  
❌ Export to PDF/PNG  
❌ Real-time WebSocket updates  
❌ Advanced chart types (cohort, funnel)  

### Future Enhancements Needed
See `AI_KPI_DASHBOARD_IMPLEMENTATION_ANALYSIS.md` for complete roadmap (12-week plan).

---

## 🎓 Learning Resources

**If you're new to:**
- **React:** https://react.dev/learn
- **TypeScript:** https://www.typescriptlang.org/docs/
- **Express:** https://expressjs.com/en/starter/basic-routing.html
- **Tailwind:** https://tailwindcss.com/docs
- **Recharts:** https://recharts.org/en-US/examples

---

## 📞 Questions?

**Architecture Questions:** See `AI_KPI_DASHBOARD_IMPLEMENTATION_ANALYSIS.md`  
**Setup Issues:** See `QUICKSTART.md`  
**Gemini Integration:** See `GEMINI_INTEGRATION_GUIDE.md`  

---

## ✅ Summary

**How I Built It:**
1. Created Express backend for file processing
2. Integrated Gemini AI for text refinement
3. Built React frontend with TypeScript
4. Connected via REST API (HTTP)
5. Used Multer for file uploads
6. Used various parsers for different file types
7. Generated dashboards with Recharts

**Key Design Decisions:**
- ✅ No database (simpler, faster)
- ✅ Real-time processing (no storage)
- ✅ AI-powered (Gemini + OpenAI)
- ✅ Modern stack (React + Express)
- ✅ Type-safe (TypeScript)

**Current Status:**
- ✅ Core functionality: COMPLETE
- ⚠️ Production features: PARTIAL (see roadmap)
- ✅ Documentation: COMPREHENSIVE

---

**Built with ❤️ using React, Node.js, and AI**

**Last Updated:** December 10, 2025

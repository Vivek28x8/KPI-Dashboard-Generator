# 🎨 Visual Architecture Diagram

**Quick Reference: How Everything Connects**

---

## 🏗️ System Overview (Simple)

```
┌──────────────┐
│    USER      │
└──────┬───────┘
       │ Browser: http://localhost:5173
       ↓
┌──────────────────────────────────────────┐
│         FRONTEND (React)                 │
│                                          │
│  Upload Page → Input Page → Dashboard   │
└──────┬───────────────────────────────────┘
       │ HTTP API Calls
       │ POST /api/upload
       │ POST /api/generate-dashboard
       │ POST /api/refine
       ↓
┌──────────────────────────────────────────┐
│         BACKEND (Node.js)                │
│                                          │
│  Multer → Parser → AI → Generator       │
└──────┬───────────────────────────────────┘
       │
       ↓
┌──────────────────────────────────────────┐
│    TEMPORARY STORAGE (Local Disk)       │
│                                          │
│    backend/uploads/*.csv                 │
│    (deleted after processing)            │
└──────────────────────────────────────────┘
```

---

## 📊 Data Flow (Detailed)

```
USER UPLOADS CSV FILE
    ↓
┌────────────────────────────────────────────────┐
│  FRONTEND: DataSourcePage.tsx                  │
│  • File selected                               │
│  • Store in state: useState<File>              │
│  • Navigate to input page                      │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  FRONTEND: KPIInputPage.tsx                    │
│  • User types: "Show January to March"        │
│  • Clicks "Refine" → AI improves it            │
│  • Clicks "Generate Dashboard"                 │
└────────────────┬───────────────────────────────┘
                 ↓
         HTTP POST Request
    fetch('http://localhost:5000/api/generate-dashboard')
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: uploadRoute.js                       │
│  • Multer receives file                        │
│  • Saves to: backend/uploads/timestamp-file    │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: File Parser                          │
│  • CSV → csv-parser                            │
│  • Excel → xlsx library                        │
│  • Result: rows = [[...], [...], ...]         │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: promptParser.js                      │
│  • Parse: "Show January to March"              │
│  • Extract: months = [1, 2, 3]                 │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: rangeFilter.js                       │
│  • Filter rows where Month IN (Jan, Feb, Mar)  │
│  • 12 rows → 3 rows                            │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: jsGenerator.js                       │
│  • Analyze 3 filtered rows                     │
│  • Generate KPI cards                          │
│  • Generate charts (line, bar, pie)            │
│  • Build JSON response                         │
└────────────────┬───────────────────────────────┘
                 ↓
┌────────────────────────────────────────────────┐
│  BACKEND: Cleanup                              │
│  • Delete uploaded file                        │
│  • fs.unlinkSync(filePath)                     │
└────────────────┬───────────────────────────────┘
                 ↓
         HTTP Response (JSON)
    { success: true, dashboard: {...} }
                 ↓
┌────────────────────────────────────────────────┐
│  FRONTEND: DashboardPage.tsx                   │
│  • Receive dashboard JSON                      │
│  • Map over kpiCards → render cards            │
│  • Map over charts → render Recharts           │
│  • Display to user                             │
└────────────────────────────────────────────────┘
```

---

## 🔄 AI Refine Flow

```
USER TYPES: "show me revanue"
    ↓
CLICKS: "Refine" button
    ↓
┌────────────────────────────────────────┐
│  FRONTEND: KPIInputPage.tsx            │
│  const response = await refineText()   │
└────────┬───────────────────────────────┘
         ↓
    POST /api/refine
    { text: "show me revanue" }
         ↓
┌────────────────────────────────────────┐
│  BACKEND: refineRoute.js               │
│  Extract text from request body        │
└────────┬───────────────────────────────┘
         ↓
┌────────────────────────────────────────┐
│  BACKEND: refineGemini.js              │
│  Call Google Gemini API                │
│  Send prompt + user text               │
└────────┬───────────────────────────────┘
         ↓
┌────────────────────────────────────────┐
│  GEMINI AI: Process                    │
│  • Fix spelling: revanue → revenue     │
│  • Improve grammar                     │
│  • Make professional                   │
└────────┬───────────────────────────────┘
         ↓
    Response: "Show revenue performance..."
         ↓
┌────────────────────────────────────────┐
│  FRONTEND: Update input field          │
│  setInput(refinedText)                 │
│  Show toast: "✅ Refined!"             │
└────────────────────────────────────────┘
```

---

## 📁 File Structure (Bird's Eye View)

```
AI KPI Dashboard 2/
│
├── 🖥️  FRONTEND
│   ├── src/
│   │   ├── App.tsx                    ← Router
│   │   ├── components/                ← Pages
│   │   │   ├── LandingPage.tsx
│   │   │   ├── DataSourcePage.tsx
│   │   │   ├── KPIInputPage.tsx
│   │   │   └── DashboardPage.tsx
│   │   └── services/
│   │       └── api.ts                 ← Backend API calls
│   ├── package.json
│   └── vite.config.ts
│
├── 🔧 BACKEND
│   └── backend/
│       ├── src/
│       │   ├── server.js              ← Express server
│       │   ├── routes/
│       │   │   ├── uploadRoute.js     ← File upload
│       │   │   └── refineRoute.js     ← Text refine
│       │   ├── services/
│       │   │   ├── analysis/
│       │   │   │   └── refineGemini.js ← AI
│       │   │   ├── rangeFilter.js     ← Filtering
│       │   │   └── dashboard/
│       │   │       └── jsGenerator.js ← Charts
│       │   └── uploads/               ← Temp files
│       ├── package.json
│       └── .env                       ← API keys
│
└── 📚 DOCS
    ├── README.md
    ├── DEVELOPER_HANDOFF.md           ← You are here!
    ├── GEMINI_INTEGRATION_GUIDE.md
    └── QUICK_REFERENCE.md
```

---

## 🔌 API Endpoints Map

```
BACKEND: http://localhost:5000
│
├── GET  /                    → Health check
├── GET  /health              → Health check
│
├── POST /api/upload          → Upload file, get dashboard
│   Input:  FormData with file
│   Output: { dashboard: {...} }
│
├── POST /api/generate-dashboard  → Upload file + prompt
│   Input:  FormData with file + prompt
│   Output: { dashboard: {...}, filtered: true }
│
├── POST /api/refine          → Improve text with AI
│   Input:  { text: "show revanue" }
│   Output: { refinedText: "Show revenue..." }
│
└── GET  /api/supported-formats → List file types
    Output: [{ extension: ".csv", ... }]
```

---

## 🎨 Component Hierarchy (Frontend)

```
App.tsx
│
├── LandingPage                     (Screen 1)
│   └── Button: "Generate Dashboard"
│
├── DataSourcePage                  (Screen 2)
│   ├── FileUpload component
│   └── Button: "Continue"
│
├── KPIInputPage                    (Screen 3)
│   ├── Textarea: User input
│   ├── Button: "Refine" (AI)
│   └── Button: "Generate Dashboard"
│
└── DashboardPage                   (Screen 4)
    ├── Summary Card
    ├── KPI Cards (map)
    │   ├── Card 1: Revenue
    │   ├── Card 2: Users
    │   └── Card 3: Churn
    └── Charts Grid (map)
        ├── LineChart (Recharts)
        ├── BarChart (Recharts)
        └── PieChart (Recharts)
```

---

## 🔐 Environment Variables

```
┌─────────────────────────────────────────┐
│  BACKEND: backend/.env                  │
├─────────────────────────────────────────┤
│  PORT=5000                              │
│  GEMINI_API_KEY=AIzaSy...              │
│  OPENAI_API_KEY=sk-...   (optional)    │
│  NODE_ENV=development                   │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│  FRONTEND: .env (optional)              │
├─────────────────────────────────────────┤
│  VITE_API_URL=http://localhost:5000    │
└─────────────────────────────────────────┘
```

---

## 🚀 Start Sequence

```
TERMINAL 1 (Backend)
┌────────────────────────────┐
│ cd backend                 │
│ npm install                │
│ npm run dev                │
│                            │
│ Output:                    │
│ 🚀 Server running on :5000 │
└────────────────────────────┘

TERMINAL 2 (Frontend)
┌────────────────────────────┐
│ npm install                │
│ npm run dev                │
│                            │
│ Output:                    │
│ ➜ Local: :5173            │
└────────────────────────────┘

BROWSER
┌────────────────────────────┐
│ Open: localhost:5173       │
│                            │
│ ✅ App running!            │
└────────────────────────────┘
```

---

## 📦 Package Dependencies

```
FRONTEND (package.json)
├── react ^18.3.1              ← UI framework
├── typescript                 ← Type safety
├── vite                       ← Build tool
├── tailwindcss                ← Styling
├── recharts ^2.15.2           ← Charts
├── @radix-ui/*                ← UI components
└── lucide-react               ← Icons

BACKEND (backend/package.json)
├── express ^4.18.2            ← Web server
├── multer ^1.4.5              ← File upload
├── cors ^2.8.5                ← CORS
├── dotenv ^16.3.1             ← Environment vars
├── csv-parser ^3.0.0          ← CSV parsing
├── xlsx ^0.18.5               ← Excel parsing
├── pdf-parse ^1.1.1           ← PDF parsing
├── mammoth ^1.6.0             ← Word parsing
├── @google/generative-ai ^0.21.0  ← Gemini AI
└── openai ^4.20.1             ← OpenAI (fallback)
```

---

## 🎯 Key Concepts (Simple)

### 1. **State Management**
```typescript
// Frontend stores everything in React state
const [file, setFile] = useState<File | null>(null);
const [dashboardData, setDashboardData] = useState<DashboardData | null>(null);
```

### 2. **No Database**
```
Files → Process → Return JSON → Delete Files
(No permanent storage)
```

### 3. **AI Integration**
```
User Text → Gemini API → Improved Text
"show revanue" → "Show revenue performance and key metrics."
```

### 4. **Real-time Filtering**
```
All Data (12 rows) → Filter by Range → Filtered Data (3 rows) → Charts
```

---

## 🔍 Debugging Tips

### Check Backend is Running
```bash
curl http://localhost:5000/health
# Should return: { "status": "healthy" }
```

### Check Frontend API Call
```javascript
// Open browser console (F12)
// Network tab → See all API calls
// Check request/response
```

### Check File Upload
```bash
# Backend logs should show:
Processing file: dashboard_kpi_2024.csv (5977 bytes)
✅ Extracted 12 rows, 3 columns
```

### Check AI Refine
```bash
# Backend logs should show:
🤖 Using Gemini AI refinement...
Original: show me revanue
Refined: Show revenue performance...
✅ Gemini AI refinement successful
```

---

**Visual Guide Complete! ✅**

For detailed explanations, see `DEVELOPER_HANDOFF.md`

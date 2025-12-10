# 🔄 Complete Flow Diagrams - AI KPI Dashboard

## 📋 Table of Contents
1. [System Architecture](#system-architecture)
2. [User Flow](#user-flow)
3. [Data Processing Flow](#data-processing-flow)
4. [Backend Pipeline](#backend-pipeline)
5. [Frontend State Flow](#frontend-state-flow)
6. [Error Handling Flow](#error-handling-flow)

---

## 🏗️ System Architecture

```
┌──────────────────────────────────────────────────────────────────────────┐
│                           USER BROWSER                                    │
│  ┌────────────────────────────────────────────────────────────────────┐ │
│  │                     REACT FRONTEND (Port 3003)                      │ │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐          │ │
│  │  │ Landing  │→ │  Data    │→ │   KPI    │→ │Dashboard │          │ │
│  │  │  Page    │  │  Source  │  │  Input   │  │   Page   │          │ │
│  │  └──────────┘  └──────────┘  └──────────┘  └──────────┘          │ │
│  │                                                                      │ │
│  │  Components:                                                         │ │
│  │  • File Upload UI (Drag & Drop)                                    │ │
│  │  • Prompt Input (Textarea + Refine)                                │ │
│  │  • AI Analysis Modal (Loading State)                               │ │
│  │  • Dashboard Display (KPIs + Charts)                               │ │
│  │  • Drill-down Modals                                                │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
│                               │                                           │
│                               │ HTTP/Fetch API                            │
│                               ↓                                           │
│  ┌─────────────────────────────────────────────────────────────────────┐ │
│  │                     API LAYER                                        │ │
│  │  • POST /api/generate-dashboard  (File + Prompt)                   │ │
│  │  • POST /api/refine              (Text Refinement)                 │ │
│  │  • GET  /api/supported-formats   (File Type Info)                  │ │
│  │  • GET  /health                  (Server Health)                   │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │ Network
                                    ↓
┌──────────────────────────────────────────────────────────────────────────┐
│                        NODE.JS BACKEND (Port 8080)                        │
│  ┌─────────────────────────────────────────────────────────────────────┐ │
│  │                         ROUTES LAYER                                 │ │
│  │  • uploadRoute.js    → File handling + dashboard generation         │ │
│  │  • refineRoute.js    → Text refinement                              │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
│                                  │                                        │
│                                  ↓                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐ │
│  │                      CONTROLLERS LAYER                               │ │
│  │  • uploadController.js   → Orchestrate upload logic                 │ │
│  │  • refineController.js   → Orchestrate refinement                   │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
│                                  │                                        │
│                                  ↓                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐ │
│  │                       SERVICES LAYER                                 │ │
│  │  ┌────────────────┐  ┌────────────────┐  ┌────────────────┐       │ │
│  │  │   File         │  │    Prompt      │  │   Dashboard    │       │ │
│  │  │  Processing    │  │    Parsing     │  │   Generation   │       │ │
│  │  │                │  │                │  │                │       │ │
│  │  │ • CSV Parse    │  │ • Range Parse  │  │ • KPI Gen      │       │ │
│  │  │ • XLSX Parse   │  │ • Date Detect  │  │ • Chart Gen    │       │ │
│  │  │ • JSON Parse   │  │ • Filter Data  │  │ • Table Gen    │       │ │
│  │  │ • PDF Parse    │  │                │  │                │       │ │
│  │  │ • DOCX Parse   │  │                │  │                │       │ │
│  │  └────────────────┘  └────────────────┘  └────────────────┘       │ │
│  │                                                                       │ │
│  │  ┌────────────────┐  ┌────────────────┐                            │ │
│  │  │   AI Services  │  │    Utilities   │                            │ │
│  │  │                │  │                │                            │ │
│  │  │ • OpenAI GPT   │  │ • File Utils   │                            │ │
│  │  │ • Gemini AI    │  │ • Data Utils   │                            │ │
│  │  │ • Local Rules  │  │ • Validators   │                            │ │
│  │  └────────────────┘  └────────────────┘                            │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
│                                  │                                        │
│                                  ↓                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐ │
│  │                      STORAGE LAYER                                   │ │
│  │  • uploads/ folder  → Temporary file storage                        │ │
│  │  • Auto-cleanup     → Delete after processing                       │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │ (Future)
                                    ↓
┌──────────────────────────────────────────────────────────────────────────┐
│                         EXTERNAL SERVICES                                 │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                        │
│  │  OpenAI    │  │   Gemini   │  │  Database  │                        │
│  │    API     │  │    API     │  │  (Future)  │                        │
│  └────────────┘  └────────────┘  └────────────┘                        │
└──────────────────────────────────────────────────────────────────────────┘
```

---

## 👤 User Flow

```
START
  │
  ├─→ [1] User opens browser
  │       http://localhost:3003/
  │
  ↓
┌─────────────────────────────────┐
│     LANDING PAGE                 │
│                                  │
│  • Welcome message               │
│  • "Generate Dashboard" button  │
│  • Feature highlights            │
└─────────────────────────────────┘
  │
  │ Click "Generate Dashboard"
  ↓
┌─────────────────────────────────┐
│     DATA SOURCE PAGE             │
│                                  │
│  • Choose connection type:       │
│    ○ File Upload ✓              │
│    ○ Database (future)          │
│    ○ API (future)               │
│                                  │
│  • Drag & drop file             │
│    OR                            │
│  • Click to browse              │
└─────────────────────────────────┘
  │
  │ User uploads file
  │ (CSV, XLSX, JSON, PDF, DOCX)
  ↓
┌─────────────────────────────────┐
│   FILE UPLOAD PROCESSING         │
│                                  │
│  ⏳ Uploading...                 │
│  📊 Validating format...         │
│  ✅ File ready!                  │
└─────────────────────────────────┘
  │
  │ Navigate to KPI Input
  ↓
┌─────────────────────────────────┐
│     KPI INPUT PAGE               │
│                                  │
│  ┌────────────────────────────┐ │
│  │ 📊 Data Source Connected   │ │
│  │ dashboard_kpi_2024.xlsx    │ │
│  │ Status: Processed & Ready  │ │
│  └────────────────────────────┘ │
│                                  │
│  📝 Prompt Input:                │
│  ┌────────────────────────────┐ │
│  │ "Show me January to March  │ │
│  │  revenue by region"        │ │
│  └────────────────────────────┘ │
│                                  │
│  [Refine ✨]  [Generate 🚀]     │
│                                  │
│  💡 Sample Prompts:              │
│  • Revenue analysis Q1          │
│  • Top 5 products by sales      │
│  • Monthly trends                │
└─────────────────────────────────┘
  │
  │ User types prompt
  │
  ├─→ [Optional] Click "Refine"
  │       │
  │       ↓
  │   ┌──────────────────────┐
  │   │  AI Refinement       │
  │   │  ⏳ Improving text...│
  │   │  ✅ "Show total      │
  │   │     revenue for      │
  │   │     January to March │
  │   │     period by region"│
  │   └──────────────────────┘
  │       │
  │       ↓ (Text updated)
  │
  └─→ Click "Generate Dashboard"
  │
  ↓
┌─────────────────────────────────┐
│   AI ANALYSIS MODAL              │
│                                  │
│      🧠 AI is Analyzing          │
│                                  │
│  ┌────────────────────────────┐ │
│  │     ⚡ Spinning loader     │ │
│  │   (Animated progress)      │ │
│  └────────────────────────────┘ │
│                                  │
│  ⏳ AI is analyzing your data... │
│  📊 Reading your file...         │
│  🔍 Parsing data structure...    │
│  📈 Analyzing metrics...          │
│  🎨 Generating visualizations... │
│                                  │
│  💡 Did you know?                │
│  Our AI can process thousands   │
│  of data points in seconds...   │
└─────────────────────────────────┘
  │
  │ (5 seconds minimum)
  │ + Backend processing time
  │
  ↓
┌─────────────────────────────────┐
│   BACKEND PROCESSING             │
│                                  │
│  1️⃣ Extract data from file      │
│  2️⃣ Parse prompt for range      │
│  3️⃣ Filter data by range        │
│  4️⃣ Generate dashboard          │
│                                  │
│  ⏱️ Processing time: ~1-2s       │
└─────────────────────────────────┘
  │
  │ Success response
  ↓
┌─────────────────────────────────┐
│     DASHBOARD PAGE               │
│                                  │
│  📊 Dashboard Title              │
│  📝 Summary: "Analysis for       │
│     January to March. Dataset   │
│     contains 3 rows..."          │
│                                  │
│  ┌──────┐ ┌──────┐ ┌──────┐    │
│  │ KPI  │ │ KPI  │ │ KPI  │    │
│  │  1   │ │  2   │ │  3   │    │
│  └──────┘ └──────┘ └──────┘    │
│                                  │
│  📈 Line Chart                   │
│  (Revenue over time)             │
│                                  │
│  📊 Bar Chart                    │
│  (Revenue by region)             │
│                                  │
│  🥧 Pie Chart                    │
│  (Distribution)                  │
│                                  │
│  📋 Data Table                   │
│  (Filtered rows)                 │
└─────────────────────────────────┘
  │
  ├─→ [Option 1] View drill-down
  │       │
  │       ↓
  │   ┌──────────────────────┐
  │   │  Drill-down Modal    │
  │   │  • Detailed metrics  │
  │   │  • Full data table   │
  │   │  • Export options    │
  │   └──────────────────────┘
  │
  ├─→ [Option 2] Create new dashboard
  │       │
  │       └─→ Back to Data Source Page
  │
  └─→ [Option 3] Go home
          │
          └─→ Back to Landing Page
```

---

## 📊 Data Processing Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                    FILE UPLOAD (Frontend)                            │
│                                                                      │
│  User Action: Select/Drop file                                      │
│  ├─ Validation: Check file type                                     │
│  ├─ Validation: Check file size (< 50MB)                           │
│  └─ Store: Save File object in state                               │
│                                                                      │
│  FormData Creation:                                                  │
│  ├─ formData.append('file', uploadedFile)                          │
│  └─ formData.append('prompt', userInput)                           │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              │ HTTP POST
                              │ multipart/form-data
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│              BACKEND: /api/generate-dashboard                        │
│                                                                      │
│  [STEP 1] FILE RECEPTION                                            │
│  ├─ Multer middleware intercepts request                            │
│  ├─ File saved: uploads/{timestamp}-{random}-{filename}            │
│  ├─ File validated: .csv, .xlsx, .json, .pdf, .docx, .txt         │
│  └─ Prompt extracted: req.body.prompt                              │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  [STEP 2] FILE TYPE DETECTION                                       │
│                                                                      │
│  const ext = path.extname(file.originalname).toLowerCase();        │
│                                                                      │
│  if (ext === '.csv')  → CSV Processing Branch                       │
│  if (ext === '.xlsx') → Excel Processing Branch                     │
│  if (ext === '.json') → JSON Processing Branch                      │
│  if (ext === '.pdf')  → PDF Processing Branch (AI)                 │
│  if (ext === '.docx') → DOCX Processing Branch (AI)                │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
        ┌─────────────────────┴─────────────────────┐
        │                                            │
        ↓                                            ↓
┌──────────────────┐                    ┌──────────────────────┐
│  STRUCTURED DATA │                    │  UNSTRUCTURED DATA   │
│   (CSV/XLSX/JSON)│                    │   (PDF/DOCX/TXT)    │
└──────────────────┘                    └──────────────────────┘
        │                                            │
        ↓                                            ↓
┌──────────────────────────────┐      ┌───────────────────────────┐
│  [STEP 3A] PARSE STRUCTURED  │      │ [STEP 3B] PARSE TEXT      │
│                              │      │                            │
│  CSV:                        │      │  PDF:                      │
│  • Stream with csv-parser    │      │  • Extract with pdf-parse  │
│  • Convert to rows[]         │      │  • Get full text           │
│                              │      │                            │
│  XLSX:                       │      │  DOCX:                     │
│  • Read with xlsx.readFile   │      │  • Extract with mammoth    │
│  • sheet_to_json(header: 1)  │      │  • Get full text           │
│  • Normalize columns         │      │                            │
│                              │      │  TXT:                      │
│  JSON:                       │      │  • Read file               │
│  • JSON.parse(file)          │      │  • Get full text           │
│  • Extract headers           │      │                            │
│  • Convert to rows[]         │      │  → Send to AI Analyzer    │
│                              │      │    (OpenAI/Gemini)        │
│  Result:                     │      │                            │
│  headers = ['Year', 'Month', │      │  Result:                   │
│              'Revenue'...]   │      │  dashboard = {             │
│  allRows = [                 │      │    title, summary,         │
│    ['2024', 'Jan', '50000'], │      │    kpis, charts            │
│    ['2024', 'Feb', '52000'], │      │  }                         │
│    ...                       │      │                            │
│  ]                           │      │                            │
└──────────────────────────────┘      └───────────────────────────┘
        │                                            │
        │                                            └─→ Return dashboard
        ↓                                                     │
┌─────────────────────────────────────────────────────────────┐
│  [STEP 4] PROMPT PARSING                                    │
│                                                              │
│  parsePromptForRange(userPrompt)                           │
│                                                              │
│  Examples:                                                   │
│  • "January to March"  → { startMonth: 1, endMonth: 3 }    │
│  • "Q1"               → { startMonth: 1, endMonth: 3 }     │
│  • "only March"       → { startMonth: 3, endMonth: 3 }     │
│  • "from April onward"→ { startMonth: 4, endMonth: 12 }    │
│  • No range           → { type: 'full' }                    │
│                                                              │
│  Result:                                                     │
│  range = {                                                   │
│    type: 'month_range',                                     │
│    startMonth: 1,                                           │
│    endMonth: 3,                                             │
│    startMonthName: 'january',                               │
│    endMonthName: 'march',                                   │
│    months: ['january', 'february', 'march']                │
│  }                                                           │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 5] DATE COLUMN DETECTION                             │
│                                                              │
│  detectDateColumn(headers, allRows)                        │
│                                                              │
│  Priority Search:                                            │
│  1. Headers: "month", "period" (highest priority)          │
│     → Found: "Month" at index 1 ✅                          │
│                                                              │
│  2. Headers: "date", "time", "timestamp" (medium)          │
│     → Skip (already found)                                  │
│                                                              │
│  3. Data patterns: "January", "Jan", date formats          │
│     → Skip (already found)                                  │
│                                                              │
│  4. Headers: "year" (lowest priority)                       │
│     → Skip (already found)                                  │
│                                                              │
│  Result: dateColumnIndex = 1 (the "Month" column)          │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 6] DATA FILTERING                                    │
│                                                              │
│  filterDatasetByRange(allRows, headers, range)            │
│                                                              │
│  Input:                                                      │
│  • allRows (12 rows: Jan-Dec)                              │
│  • dateColumnIndex = 1                                      │
│  • range.months = ['january', 'february', 'march']        │
│                                                              │
│  Filtering Logic:                                            │
│  filteredRows = allRows.filter(row => {                    │
│    const dateValue = row[1].toLowerCase();                 │
│    return range.months.some(m => dateValue.includes(m));  │
│  });                                                         │
│                                                              │
│  Process:                                                    │
│  ├─ Row 0: ['2024', 'January', '50000']   → Match ✅       │
│  ├─ Row 1: ['2024', 'February', '52000']  → Match ✅       │
│  ├─ Row 2: ['2024', 'March', '48000']     → Match ✅       │
│  ├─ Row 3: ['2024', 'April', '51000']     → No match ❌    │
│  ├─ Row 4: ['2024', 'May', '53000']       → No match ❌    │
│  └─ ...                                                      │
│                                                              │
│  Result:                                                     │
│  • filteredRows.length = 3 (Jan, Feb, Mar)                 │
│  • allRows.length = 12 (original)                          │
│  • Reduction: 75% (9 rows removed)                         │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 7] COLUMN ANALYSIS                                   │
│                                                              │
│  analyzeColumns(filteredRows, headers)                     │
│                                                              │
│  For each column:                                            │
│  ├─ Check if numeric (parseFloat succeeds)                 │
│  ├─ Check if date (month names, date patterns)            │
│  ├─ Check if category (limited unique values)             │
│  └─ Otherwise: text                                         │
│                                                              │
│  Result:                                                     │
│  {                                                           │
│    numeric: [                                               │
│      { index: 2, name: 'Revenue', values: [...] },        │
│      { index: 3, name: 'Target', values: [...] }          │
│    ],                                                        │
│    date: [                                                   │
│      { index: 1, name: 'Month', values: [...] }           │
│    ],                                                        │
│    category: [                                               │
│      { index: 4, name: 'Region', values: [...] }          │
│    ],                                                        │
│    text: []                                                  │
│  }                                                           │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 8] KPI GENERATION                                    │
│                                                              │
│  generateKPIs(filteredRows, numericColumns)                │
│                                                              │
│  For each numeric column:                                    │
│  ├─ Calculate total: sum(values)                           │
│  ├─ Calculate average: total / count                        │
│  ├─ Calculate growth: ((current - prev) / prev) * 100     │
│  └─ Determine trend: "up" or "down"                        │
│                                                              │
│  Example (Revenue column):                                   │
│  • Total: 50000 + 52000 + 48000 = 150,000                  │
│  • Average: 150000 / 3 = 50,000                            │
│  • Growth: ((48000 - 50000) / 50000) * 100 = -4%          │
│  • Trend: "down"                                            │
│                                                              │
│  Result:                                                     │
│  kpis = [                                                    │
│    {                                                         │
│      title: "Total Revenue",                                │
│      value: "$150,000",                                     │
│      trend: "down",                                         │
│      change: "-4%"                                          │
│    },                                                        │
│    ...                                                       │
│  ]                                                           │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 9] CHART GENERATION                                  │
│                                                              │
│  generateCharts(filteredRows, columns)                     │
│                                                              │
│  Chart 1: Line Chart (Time Series)                          │
│  ├─ X-axis: Date column (Month)                            │
│  ├─ Y-axis: First numeric column (Revenue)                 │
│  └─ Data: [                                                  │
│      { name: 'January', value: 50000 },                    │
│      { name: 'February', value: 52000 },                   │
│      { name: 'March', value: 48000 }                       │
│    ]                                                         │
│                                                              │
│  Chart 2: Bar Chart (Categorical)                           │
│  ├─ X-axis: Category column (Region)                       │
│  ├─ Y-axis: Numeric column (Revenue)                       │
│  └─ Data: [                                                  │
│      { name: 'North', value: 80000 },                      │
│      { name: 'South', value: 70000 }                       │
│    ]                                                         │
│                                                              │
│  Chart 3: Pie Chart (Distribution)                          │
│  ├─ Category: First category column                         │
│  ├─ Value: Sum by category                                  │
│  └─ Data: [                                                  │
│      { name: 'North', value: 53.3 },                       │
│      { name: 'South', value: 46.7 }                        │
│    ]                                                         │
│                                                              │
│  Chart 4: Table (Top Rows)                                  │
│  └─ Rows: First 10 filtered rows                           │
│                                                              │
│  Chart 5: Summary Stats                                      │
│  └─ Aggregations: min, max, avg, median for each numeric   │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 10] DASHBOARD ASSEMBLY                               │
│                                                              │
│  dashboard = {                                               │
│    title: "Data Analysis",                                  │
│    summary: "Analysis for january to march. Dataset        │
│              contains 3 rows (filtered from 12 total       │
│              rows).",                                        │
│    kpis: [...],  // From Step 8                            │
│    charts: [...], // From Step 9                            │
│    promptContext: {                                          │
│      originalPrompt: "Show me January to March revenue",   │
│      filteredRowCount: 3,                                   │
│      originalRowCount: 12,                                  │
│      wasFiltered: true,                                     │
│      range: {                                                │
│        type: 'month_range',                                 │
│        startMonth: 1,                                       │
│        endMonth: 3,                                         │
│        startMonthName: 'january',                           │
│        endMonthName: 'march'                                │
│      }                                                       │
│    }                                                         │
│  }                                                           │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 11] FILE CLEANUP                                     │
│                                                              │
│  fs.unlinkSync(filePath);                                   │
│  • Delete uploaded file from uploads/                       │
│  • Free up disk space                                        │
└─────────────────────────────────────────────────────────────┘
        │
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 12] SEND RESPONSE                                    │
│                                                              │
│  res.json({                                                  │
│    success: true,                                           │
│    dashboard: { ... },                                       │
│    filtered: true,                                           │
│    filtering: {                                              │
│      originalRows: 12,                                      │
│      filteredRows: 3,                                       │
│      removedRows: 9,                                        │
│      range: { ... }                                          │
│    }                                                         │
│  });                                                         │
│                                                              │
│  HTTP 200 OK                                                 │
│  Content-Type: application/json                             │
└─────────────────────────────────────────────────────────────┘
        │
        │ Network
        ↓
┌─────────────────────────────────────────────────────────────┐
│  [STEP 13] FRONTEND RECEIVES RESPONSE                       │
│                                                              │
│  • Close "AI Analyzing" modal                               │
│  • Parse JSON response                                       │
│  • Show success toast                                        │
│  • Navigate to Dashboard page                               │
│  • Render KPIs and charts                                    │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔧 Backend Pipeline (Detailed)

```
REQUEST: POST /api/generate-dashboard
├─ Headers: Content-Type: multipart/form-data
├─ Body: { file: File, prompt: string }
└─ Size: < 50MB

        │
        ↓
┌────────────────────────────┐
│   MIDDLEWARE: Multer       │
│                            │
│  • Intercept multipart     │
│  • Save file to disk       │
│  • Validate file type      │
│  • Check file size         │
│  • Add to req.file         │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   ROUTE HANDLER            │
│   uploadRoute.js           │
│                            │
│  • Extract req.file        │
│  • Extract req.body.prompt │
│  • Log request details     │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   FILE TYPE CHECK          │
│                            │
│  ext = path.extname()      │
│                            │
│  if (.csv)  → Branch A     │
│  if (.xlsx) → Branch B     │
│  if (.json) → Branch C     │
│  if (.pdf)  → Branch D     │
│  if (.docx) → Branch E     │
└────────────────────────────┘
        │
        ├───────────────────────┐
        │                       │
        ↓                       ↓
┌─────────────┐       ┌─────────────┐
│  BRANCH A   │       │  BRANCH D   │
│  CSV Parse  │       │  PDF Parse  │
│             │       │  + AI       │
│ csv-parser  │       │ pdf-parse   │
│ (streaming) │       │ → OpenAI    │
└─────────────┘       └─────────────┘
        │                       │
        ↓                       └→ Return
┌─────────────┐                   dashboard
│  BRANCH B   │
│  XLSX Parse │
│             │
│ xlsx lib    │
│ sheet_to_   │
│ json()      │
└─────────────┘
        │
        ↓
┌─────────────┐
│  BRANCH C   │
│  JSON Parse │
│             │
│ JSON.parse()│
└─────────────┘
        │
        │ (All branches merge here)
        ↓
┌────────────────────────────┐
│   DATA EXTRACTED           │
│                            │
│  headers = [...]           │
│  allRows = [...]           │
│                            │
│  Log: "✅ Extracted N rows"│
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   PROMPT PARSING           │
│   rangeFilter.js           │
│                            │
│  parsePromptForRange()     │
│  • Regex matching          │
│  • Month name detection    │
│  • Quarter detection       │
│  • Range normalization     │
│                            │
│  Result: range object      │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   DATE COLUMN DETECTION    │
│   rangeFilter.js           │
│                            │
│  detectDateColumn()        │
│  • Priority keywords       │
│  • Header analysis         │
│  • Data pattern check      │
│                            │
│  Result: columnIndex       │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   DATA FILTERING           │
│   rangeFilter.js           │
│                            │
│  filterDatasetByRange()    │
│  • Use dateColumnIndex     │
│  • Match against range     │
│  • Keep matching rows      │
│                            │
│  Result: filteredRows      │
│                            │
│  Log: "🔍 Filtered X → Y"  │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   VALIDATION CHECK         │
│                            │
│  if (filteredRows === 0)   │
│    return 400 error        │
│                            │
│  else                      │
│    continue ✅             │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   DASHBOARD GENERATION     │
│   jsGenerator.js           │
│                            │
│  generateDashboardFromData()│
│  ├─ analyzeColumns()       │
│  ├─ generateKPIs()         │
│  └─ generateCharts()       │
│                            │
│  Result: dashboard object  │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   METADATA ADDITION        │
│                            │
│  dashboard.promptContext = {│
│    originalPrompt,         │
│    filteredRowCount,       │
│    originalRowCount,       │
│    wasFiltered,            │
│    range                   │
│  }                         │
│                            │
│  Update summary text       │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   FILE CLEANUP             │
│                            │
│  fs.unlinkSync(filePath)   │
│  • Delete uploaded file    │
│  • Free disk space         │
└────────────────────────────┘
        │
        ↓
┌────────────────────────────┐
│   RESPONSE CONSTRUCTION    │
│                            │
│  res.json({                │
│    success: true,          │
│    dashboard,              │
│    filtered,               │
│    filtering: { ... }      │
│  })                        │
│                            │
│  Status: 200 OK            │
└────────────────────────────┘
        │
        ↓
    FRONTEND
```

---

## 🎨 Frontend State Flow

```
APPLICATION STATE (App.tsx)
├─ currentScreen: 'landing' | 'datasource' | 'input' | 'dashboard' | 'drilldown'
├─ dataSources: DataSource[]
├─ kpiData: { userInput, generatedAt, dashboard }
└─ drillDownData: DrillDownData | null

NAVIGATION FLOW:
├─ navigateTo('datasource')
│  └─ setCurrentScreen('datasource')
│
├─ navigateTo('input', { uploadedFile })
│  ├─ setCurrentScreen('input')
│  └─ setDataSources([{ type: 'file', uploadedFile }])
│
├─ navigateTo('dashboard', { dashboard, userInput, generatedAt })
│  ├─ setCurrentScreen('dashboard')
│  └─ setKpiData({ dashboard, userInput, generatedAt })
│
└─ navigateTo('drilldown', drillDownData)
   ├─ setCurrentScreen('drilldown')
   └─ setDrillDownData(drillDownData)

STATE TRANSITIONS:
┌────────────┐
│  landing   │
└────────────┘
      │
      │ Click "Generate Dashboard"
      ↓
┌────────────┐
│ datasource │
└────────────┘
      │
      │ Upload file
      ↓
┌────────────┐
│   input    │
└────────────┘
      │
      │ Generate dashboard
      ├─ setIsGenerating(true)
      ├─ Show AI modal (5s min)
      ├─ Fetch dashboard from backend
      └─ setIsGenerating(false)
      ↓
┌────────────┐
│ dashboard  │
└────────────┘
      │
      ├─ Click KPI → Open drilldown modal
      ├─ Click chart → Open drilldown modal
      ├─ Click "New Dashboard" → Back to datasource
      └─ Click "Home" → Back to landing

DATA FLOW (KPIInputPage):
┌────────────────────────────────────┐
│  Component State                    │
│  ├─ input: string                  │
│  ├─ isRephrasing: boolean          │
│  ├─ isGenerating: boolean          │
│  └─ analysisStage: string          │
└────────────────────────────────────┘
        │
        ├─ User types → setInput(text)
        │
        ├─ User clicks "Refine"
        │  ├─ setIsRephrasing(true)
        │  ├─ POST /api/refine
        │  ├─ setInput(refinedText)
        │  └─ setIsRephrasing(false)
        │
        └─ User clicks "Generate"
           ├─ Validation: Check input
           ├─ Validation: Check uploadedFile
           │
           ├─ setIsGenerating(true)
           ├─ setAnalysisStage('AI is analyzing...')
           │
           ├─ Progressive updates (every 1s):
           │  ├─ 1s: 'Reading your file...'
           │  ├─ 2s: 'Parsing data structure...'
           │  ├─ 3s: 'Analyzing metrics...'
           │  └─ 4s: 'Generating visualizations...'
           │
           ├─ After 5s: Call fetchDashboard()
           │  ├─ Create FormData
           │  ├─ POST /api/generate-dashboard
           │  ├─ Wait for response
           │  └─ setIsGenerating(false)
           │
           └─ Navigate to dashboard with data
```

---

## ⚠️ Error Handling Flow

```
ERROR SCENARIOS & HANDLING:

[1] NO FILE UPLOADED
    │
    ├─ Check: if (!uploadedFile)
    ├─ Action: toast.error('Please upload a file first')
    └─ Stop: return early

[2] FILE TOO LARGE (> 50MB)
    │
    ├─ Detected: Multer middleware
    ├─ Error: MulterError (LIMIT_FILE_SIZE)
    ├─ Response: 413 status
    └─ Frontend: toast.error('File too large (max 50MB)')

[3] INVALID FILE TYPE
    │
    ├─ Detected: Multer fileFilter
    ├─ Error: 'File type not allowed'
    ├─ Response: 400 status
    └─ Frontend: toast.error('File type not supported')

[4] FILE PARSING ERROR
    │
    ├─ Detected: In parse function (try-catch)
    ├─ Log: console.error('Parse error')
    ├─ Response: 500 status
    └─ Frontend: toast.error('Failed to parse file')

[5] NO DATA AFTER FILTERING
    │
    ├─ Check: if (filteredRows.length === 0)
    ├─ Response: 400 status
    ├─ Message: 'No data matches specified date range'
    ├─ Hint: 'Try adjusting your date range'
    └─ Frontend: toast.error(message)

[6] NETWORK ERROR
    │
    ├─ Detected: fetch() catch block
    ├─ Log: console.error('Network error')
    ├─ Action: setIsGenerating(false)
    └─ Frontend: toast.error('Network error. Check connection.')

[7] BACKEND NOT RUNNING
    │
    ├─ Detected: fetch() fails immediately
    ├─ Error: 'Failed to fetch'
    ├─ Action: setIsGenerating(false)
    └─ Frontend: toast.error('Backend not responding')

[8] INVALID RESPONSE
    │
    ├─ Check: if (!response.ok)
    ├─ Log: console.error('Invalid response')
    ├─ Action: setIsGenerating(false)
    └─ Frontend: toast.error('Something went wrong')

RECOVERY STRATEGIES:

[A] Fallback to Local Refine
    │
    ├─ Trigger: AI API key missing
    ├─ Action: Use refineLocally()
    └─ Result: Rule-based refinement

[B] Fallback to Full Dataset
    │
    ├─ Trigger: Date column not found
    ├─ Action: return allRows (no filtering)
    ├─ Warning: Log to console
    └─ Result: Dashboard from full data

[C] Fallback to Pre-processed Data
    │
    ├─ Trigger: Generation error
    ├─ Check: if (uploadedSource.dashboardData)
    ├─ Action: Use cached dashboard
    └─ Result: Show pre-processed dashboard

[D] Retry with Delay
    │
    ├─ Trigger: Transient network error
    ├─ Action: setTimeout(() => retry(), 2000)
    └─ Result: Automatic retry after 2s

ERROR LOGGING:

Backend:
├─ console.error('❌ Error:', error)
├─ Include error stack trace
└─ Log to backend.log file

Frontend:
├─ console.error('Generation error:', error)
├─ Show user-friendly toast
└─ Log to browser console
```

---

## 📊 Complete End-to-End Flow Summary

```
1. USER OPENS APP
   └─> Landing Page

2. CLICKS "GENERATE DASHBOARD"
   └─> Data Source Page

3. UPLOADS FILE (CSV/XLSX/JSON)
   ├─> File validated
   ├─> File saved to state
   └─> Navigate to KPI Input Page

4. ENTERS PROMPT
   ├─> "Show me January to March revenue by region"
   └─> Optionally clicks "Refine" (AI improvement)

5. CLICKS "GENERATE DASHBOARD"
   ├─> Show AI Analysis Modal (5s minimum)
   ├─> Create FormData (file + prompt)
   └─> POST /api/generate-dashboard

6. BACKEND RECEIVES REQUEST
   ├─> Multer saves file
   ├─> Extract data (CSV/XLSX/JSON)
   ├─> Parse prompt for date range
   ├─> Detect date column
   ├─> Filter data by range (12 rows → 3 rows)
   ├─> Generate dashboard (KPIs + charts)
   ├─> Add metadata (filtering info)
   ├─> Delete uploaded file
   └─> Return JSON response

7. FRONTEND RECEIVES RESPONSE
   ├─> Close AI modal
   ├─> Show success toast
   ├─> Navigate to Dashboard Page
   └─> Render KPIs and charts

8. USER VIEWS DASHBOARD
   ├─> See 3 months of data (filtered!)
   ├─> Click KPI for drill-down
   ├─> Click chart for details
   ├─> Export or share dashboard
   └─> Create new dashboard

TIMING:
├─ Frontend modal: 5 seconds (minimum UX)
├─ Backend processing: 1-2 seconds
└─ Total time: 6-7 seconds
```

---

**All flow diagrams complete! System is well-documented with clear data flow!** ✅

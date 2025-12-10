# 🚀 Local Preview Guide - AI KPI Dashboard

## ✅ Servers Are Running!

### Frontend (React + Vite)
- **URL**: http://localhost:3003/
- **Status**: ✅ Running
- **Technology**: React 18, Vite, TailwindCSS
- **Hot Reload**: Enabled (changes auto-refresh)

### Backend (Node.js + Express)
- **URL**: http://localhost:8080/
- **Status**: ✅ Running
- **Health Check**: http://localhost:8080/health
- **Technology**: Node.js, Express, Gemini AI, OpenAI
- **Auto Restart**: Enabled (nodemon watches for changes)

---

## 🎯 Quick Access

### Open the Application
👉 **Click here**: [http://localhost:3003/](http://localhost:3003/)

### Test Backend API
```bash
# Health check
curl http://localhost:8080/health

# Test Gemini AI refine
curl -X POST http://localhost:8080/api/refine \
  -H "Content-Type: application/json" \
  -d '{"text":"show me revenue trends"}'
```

---

## 🧪 Testing the AI Analysis Modal

### Step 1: Upload a File
1. Open http://localhost:3003/
2. Click "Get Started" or "Create New Dashboard"
3. Upload a data file (CSV, Excel, JSON, etc.)

### Step 2: Enter KPI Description
1. After file upload, enter your KPI requirements
2. Example: "Show me total revenue, top 5 products by sales, and monthly trends"

### Step 3: Click "Generate Dashboard"
1. Click the "Generate Dashboard" button
2. **Watch the AI Analysis Modal appear!** 🎉
   - Animated brain icon with sparkles
   - Progressive stage updates
   - Shimmer progress bar
   - Modal stays open during processing
   - Automatically closes when done

### Step 4: View Generated Dashboard
- Dashboard displays with your KPIs
- Charts and metrics are interactive
- You can share, export, or embed

---

## 📁 Sample Files for Testing

You can find a sample Excel file in the project root:
- `dashboard_kpi_2026.xlsx`

Or create your own CSV with this structure:
```csv
Date,Product,Revenue,Units,Region
2024-01-01,Product A,1500,50,North
2024-01-01,Product B,2000,75,South
2024-02-01,Product A,1800,60,North
2024-02-01,Product B,2200,80,South
```

---

## 🎨 Features to Test

### 1. **AI Analysis Modal** (NEW!)
- Upload file → Enter KPI requirements → Click "Generate Dashboard"
- Modal shows: "AI is analyzing..."
- Progressive updates during processing
- Auto-closes when complete

### 2. **Refine Button** (Gemini AI)
- Enter text in KPI field
- Click "Refine" button
- AI enhances your prompt for better results

### 3. **Dashboard Features**
- Interactive charts (hover, click)
- KPI cards with metrics
- Export options (PNG, PDF, CSV, JSON)
- Share via link
- Embed code generation

### 4. **File Upload**
- Drag & drop files
- Support for: CSV, Excel (XLSX/XLS), JSON, PDF, DOCX, TXT
- Real-time upload progress
- File preview after upload

---

## 🛠️ Development Commands

### Restart Frontend
```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
npm run dev
```

### Restart Backend
```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"
PORT=8080 npm run dev
```

### Install Dependencies
```bash
# Frontend
npm install

# Backend
cd backend && npm install
```

### Build for Production
```bash
# Frontend
npm run build

# Backend
cd backend && npm run start
```

---

## 🔧 Configuration

### Environment Variables

**Frontend** (`.env`)
```bash
VITE_API_URL=http://localhost:8080
```

**Backend** (`backend/.env`)
```bash
PORT=8080
GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM
DEFAULT_AI_PROVIDER=gemini
# OPENAI_API_KEY=your_openai_api_key_here
# OPENAI_MODEL=gpt-4o-mini
```

---

## 📊 API Endpoints

### Health Check
```bash
GET http://localhost:8080/health
```

### Upload & Generate Dashboard
```bash
POST http://localhost:8080/api/generate-dashboard
Content-Type: multipart/form-data

Body:
- file: [uploaded file]
- prompt: "User's KPI requirements"
```

### Refine Text (Gemini AI)
```bash
POST http://localhost:8080/api/refine
Content-Type: application/json

Body:
{
  "text": "show me revenue trends",
  "aiProvider": "gemini",
  "enhanceDashboard": true
}
```

### File Upload Only
```bash
POST http://localhost:8080/api/upload
Content-Type: multipart/form-data

Body:
- file: [uploaded file]
```

---

## 🐛 Troubleshooting

### Frontend Not Loading?
1. Check if port 3003 is available
2. Restart frontend: `npm run dev`
3. Check browser console for errors
4. Clear browser cache

### Backend Not Responding?
1. Check backend health: `curl http://localhost:8080/health`
2. Restart backend: `cd backend && PORT=8080 npm run dev`
3. Check backend logs in terminal
4. Verify `.env` file exists in backend folder

### Modal Not Appearing?
1. Open browser DevTools (F12)
2. Check Console for errors
3. Verify backend is running on port 8080
4. Check Network tab for API calls

### File Upload Failing?
1. Check file size (default limit: 50MB)
2. Verify file format is supported
3. Check backend uploads folder exists: `backend/uploads/`
4. Check backend logs for errors

---

## 📖 Additional Documentation

- **AI Analysis Flow**: See `AI_ANALYSIS_FLOW.md`
- **Developer Handoff**: See `DEVELOPER_HANDOFF.md`
- **Gemini Integration**: See `GEMINI_INTEGRATION_GUIDE.md`
- **Implementation Details**: See `IMPLEMENTATION_SUMMARY.md`

---

## ✨ What's New in This Update

1. **AI Analysis Modal**
   - Beautiful animated popup when generating dashboard
   - Shows "AI is analyzing..." with progress indicators
   - Progressive stage updates (Reading, Parsing, Analyzing, etc.)
   - Automatically closes when processing complete
   - Non-dismissible during processing

2. **Enhanced Dialog Component**
   - Added `hideCloseButton` prop support
   - Prevents closing during critical operations

3. **Shimmer Animation**
   - Custom CSS keyframe animation for progress bar
   - Smooth gradient animation effect

---

## 🎉 Enjoy Testing!

Your application is now running and ready for testing! 

**Next Steps:**
1. Open http://localhost:3003/ in your browser
2. Try uploading the sample Excel file
3. Click "Generate Dashboard" to see the AI modal in action
4. Explore all the features!

If you need any help, check the documentation files or the troubleshooting section above.

Happy testing! 🚀

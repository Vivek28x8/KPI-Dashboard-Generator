# 🚀 Quick Start Guide - Dynamic Dashboard

## Start the Application (2 terminals)

### Terminal 1 - Backend
```bash
cd backend
npm install
cp .env.example .env
# Edit .env and add your OpenAI API key: OPENAI_API_KEY=sk-...
npm run dev
```
✅ Backend running at http://localhost:5000

### Terminal 2 - Frontend
```bash
npm install
npm run dev
```
✅ Frontend running at http://localhost:5173

---

## Test Dynamic Features (Choose One)

### 🎯 Option 1: Upload Sample CSV (Fastest)
1. Open http://localhost:5173
2. Click **"Generate Dashboard"**
3. Click **"Upload File"** tab
4. Upload the provided `sample-data.csv` file
5. Wait 5-10 seconds for AI processing
6. 🎉 See your dynamic dashboard with charts!

### 🎯 Option 2: Upload Sample JSON
1. Follow steps 1-3 above
2. Upload the provided `sample-data.json` file
3. See KPI cards and charts generated from JSON data

### 🎯 Option 3: Upload Your Own File
Supported formats:
- **CSV** - Spreadsheet data
- **XLSX** - Excel files  
- **JSON** - Structured data
- **PDF** - Reports with tables/numbers
- **DOCX** - Word documents
- **TXT** - Plain text with data

---

## What You'll See

### After Upload Success:
- ✅ **Green banner**: "AI-Generated Dashboard"
- 📊 **KPI Cards**: Metrics extracted from your file
- 📈 **Charts**: Auto-generated visualizations
  - Line charts for time series
  - Bar charts for categories
  - Pie charts for distributions
  - Tables for structured data
- 📝 **Summary**: AI-generated document summary
- 💡 **Key Findings**: Insights from your data

---

## Test AI Text Refinement

1. After upload, click **"Data Sources"** in sidebar
2. Go back and click **"New Dashboard"** → Skip to input
3. Type something with typos: `genrate novemember data`
4. Click **"Refine"** button
5. See corrected text: `Generate November data`

---

## Troubleshooting

### ❌ "Failed to upload document"
- Check backend is running (Terminal 1)
- Verify OpenAI API key in `backend/.env`
- Check file size < 50MB

### ❌ "Backend is not healthy"  
- Restart backend: `npm run dev` in Terminal 1
- Check port 5000 is not in use

### ❌ Charts not showing
- Check browser console (F12)
- Verify file has actual data (not empty)
- Try sample files first

---

## Sample Data Files Provided

📁 **sample-data.csv** - Revenue and user metrics  
📁 **sample-data.json** - Sales performance data

Both files are ready to upload and will generate beautiful dashboards!

---

## Next Steps

✅ Upload your own business data  
✅ Try different file formats  
✅ Explore chart drill-down  
✅ Test collaboration features (Share/Export)  

For detailed setup: See **SETUP.md**  
For implementation details: See **IMPLEMENTATION.md**

---

## Quick Commands Reference

```bash
# Start backend
cd backend && npm run dev

# Start frontend (new terminal)
npm run dev

# Check backend health
curl http://localhost:5000/health

# Check supported formats
curl http://localhost:5000/api/supported-formats
```

---

## 🎉 That's it! 

You now have a fully functional AI-powered KPI dashboard with dynamic data!

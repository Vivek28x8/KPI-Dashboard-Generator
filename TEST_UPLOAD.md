# 🧪 Test File Upload with Your Excel File

## Your curl command shows you're trying to upload: `dashboard_kpi_2025.xlsx`

The issue is the **backend is not running**. Here's how to fix it:

---

## ✅ Step-by-Step Solution

### Step 1: Start the Backend

Open a **new terminal** and run:

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"

# Make sure you have your OpenAI API key in .env
# Then start the backend:
PORT=5000 npm run dev
```

**Wait for:** `🚀 Server running on port 5000`

**Keep this terminal open!**

---

### Step 2: Test Backend is Running

In another terminal:

```bash
curl http://localhost:5000/health
```

✅ **Should return:** `{"status":"healthy","timestamp":"..."}`

---

### Step 3: Test File Upload (Simple Way)

Use the test script I created:

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
./test-backend.sh
```

This will:
1. Check if backend is running
2. Test the health endpoint
3. Upload sample-data.csv
4. Show you the results

---

### Step 4: Upload Your Excel File

#### Option A: Using curl (Fixed Version)

```bash
# Navigate to where your file is
cd /path/to/your/file

# Upload it
curl -X POST http://localhost:5000/api/upload \
  -F "file=@dashboard_kpi_2025.xlsx" \
  -H "Accept: application/json"
```

#### Option B: Using the Web UI (Easier)

1. Start backend (Step 1)
2. Open browser: http://localhost:3003/
3. Click "Generate Dashboard"
4. Click "Upload File" tab
5. Select your `dashboard_kpi_2025.xlsx` file
6. Click upload
7. Watch it process!

---

## 🔍 Why Your curl Command Didn't Work

### Issues with Your Command:

1. ❌ **Empty file data:** Your curl has no actual file content
   ```
   --data-raw $'------WebKitFormBoundary...\r\n\r\n\r\n------...'
   ```
   This is empty - no file bytes!

2. ❌ **Manual multipart boundary:** Complex and error-prone
   
3. ❌ **Backend not running:** Port 5000 has nothing listening

### Fixed Version:

```bash
curl -X POST http://localhost:5000/api/upload \
  -F "file=@dashboard_kpi_2025.xlsx"
```

Much simpler! The `-F` flag:
- ✅ Automatically sets Content-Type
- ✅ Handles multipart/form-data correctly
- ✅ Includes actual file content
- ✅ Sets proper boundaries

---

## 📊 Expected Response

### Success (HTTP 200):

```json
{
  "success": true,
  "dashboard": {
    "summary": "Document summary...",
    "keyFindings": ["Finding 1", "Finding 2"],
    "kpiCards": [
      {
        "id": "kpi-1",
        "title": "Total Revenue",
        "value": "$847,562",
        "format": "currency"
      }
    ],
    "charts": [
      {
        "id": "chart-1",
        "type": "line",
        "title": "Revenue Over Time",
        "data": [...]
      }
    ],
    "metadata": {
      "generatedAt": "2025-12-09T...",
      "chartCount": 3,
      "kpiCount": 4,
      "documentType": "Sales Report"
    }
  },
  "message": "Dashboard generated successfully"
}
```

### Error (Backend Not Running):

```
curl: (7) Failed to connect to localhost port 5000 after 0 ms: Couldn't connect to server
```

**Fix:** Start the backend!

### Error (No API Key):

```json
{
  "error": "OpenAI API key not configured",
  "message": "Please set OPENAI_API_KEY in your .env file"
}
```

**Fix:** Add your API key to `backend/.env`

---

## 🎯 Complete Test Workflow

```bash
# Terminal 1: Start Backend
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"
PORT=5000 npm run dev
# Keep open, watch logs

# Terminal 2: Test Upload
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"

# Quick test with sample file
curl -X POST http://localhost:5000/api/upload \
  -F "file=@sample-data.csv"

# Test with your Excel file
curl -X POST http://localhost:5000/api/upload \
  -F "file=@/path/to/dashboard_kpi_2025.xlsx"

# Pretty print response
curl -X POST http://localhost:5000/api/upload \
  -F "file=@sample-data.csv" | jq .
```

---

## 🐛 Troubleshooting Your Upload

### Check 1: Is backend running?
```bash
lsof -ti:5000
# Should show a process ID
```

### Check 2: Can you reach it?
```bash
curl http://localhost:5000/health
# Should return JSON
```

### Check 3: Is file accessible?
```bash
ls -lh dashboard_kpi_2025.xlsx
# Should show file size
```

### Check 4: Is API key set?
```bash
cat backend/.env | grep OPENAI_API_KEY
# Should show your actual key
```

### Check 5: Watch backend logs
Look at the terminal where backend is running - it will show:
- File received
- Processing started
- OpenAI API calls
- Response generated

---

## 💡 Pro Tips

### Tip 1: Use `-v` for debugging
```bash
curl -v -X POST http://localhost:5000/api/upload \
  -F "file=@dashboard_kpi_2025.xlsx"
```
Shows full request/response headers

### Tip 2: Save response to file
```bash
curl -X POST http://localhost:5000/api/upload \
  -F "file=@dashboard_kpi_2025.xlsx" \
  -o response.json
```

### Tip 3: Check file size
```bash
# Backend supports up to 50MB
ls -lh dashboard_kpi_2025.xlsx | awk '{print $5}'
```

### Tip 4: Test with known good file first
```bash
# Use our sample file first
curl -X POST http://localhost:5000/api/upload \
  -F "file=@sample-data.csv"
```

---

## ✅ When Upload Works

You'll see in backend terminal:
```
Processing file: dashboard_kpi_2025.xlsx (45678 bytes)
Extracting text from .xlsx file: dashboard_kpi_2025.xlsx
Extracted 2345 characters from document
Analyzing document with LLM...
Document analysis completed successfully
Generating dashboard configuration...
```

And curl returns JSON with your dashboard!

---

## 🚀 Quick Start Commands

```bash
# 1. Start backend (Terminal 1)
cd backend && PORT=5000 npm run dev

# 2. Test it works (Terminal 2)
curl http://localhost:5000/health

# 3. Upload your file
curl -X POST http://localhost:5000/api/upload \
  -F "file=@dashboard_kpi_2025.xlsx" | jq .

# Done! 🎉
```

---

**Bottom Line:** Your curl command structure was close, but the backend just needs to be running first!

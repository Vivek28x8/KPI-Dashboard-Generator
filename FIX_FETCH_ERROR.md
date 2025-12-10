# 🔧 FIX: "Fetch Failed" Error - Backend Not Running

## Problem Identified

The "fetch failed" error occurs because the **backend server is not running**. The automated start fails due to macOS security permissions that prevent network socket binding.

## ✅ SOLUTION: Manual Backend Start (Required)

### Quick Fix (2 minutes)

**Step 1:** Open a new terminal (⌘ + T)

**Step 2:** Run these commands:

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"

# Start backend (choose a free port)
PORT=5000 npm run dev
```

**Expected Output:**
```
🚀 Server running on port 5000
📁 Environment: development
```

**Step 3:** Leave this terminal open (backend must stay running)

**Step 4:** Refresh your browser and try uploading a file again!

---

## ⚠️ Important: OpenAI API Key

For file uploads to work, you need an OpenAI API key:

1. Get your key from: https://platform.openai.com/api-keys
2. Edit the backend/.env file:
```bash
nano "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/.env"
```
3. Replace `your_openai_api_key_here` with your actual key:
```
OPENAI_API_KEY=sk-YOUR-ACTUAL-KEY-HERE
```
4. Save and restart the backend

---

## 🔍 Verify Backend is Running

In a new terminal, run:

```bash
curl http://localhost:5000/health
```

✅ **Success:** You should see: `{"status":"healthy","timestamp":"..."}`

❌ **Failure:** "Connection refused" means backend is not running

---

## 🧪 Test File Upload

Once backend is running:

1. Open: http://localhost:3003/
2. Click: **"Generate Dashboard"**
3. Click: **"Upload File"** tab
4. Upload: `sample-data.csv`
5. ✅ **Success:** Progress bar → AI processing → Dashboard appears!

---

## 🐛 Troubleshooting

### Error: "Port 5000 already in use"

**Fix:** Use a different port and update frontend .env

```bash
# Start backend on port 5555
cd backend
PORT=5555 npm run dev
```

Then edit frontend `.env`:
```bash
# Edit: /Users/mac-obs-54/Downloads/AI KPI Dashboard 2/.env
VITE_API_URL=http://localhost:5555
```

Frontend will auto-reload.

### Error: "OpenAI API key not configured"

**Fix:** Add your API key to `backend/.env`

```bash
nano backend/.env
# Add: OPENAI_API_KEY=sk-YOUR-KEY
```

### Error: "listen EPERM: operation not permitted"

This is the macOS security issue. **Solutions:**

**Option A: Use different port (easiest)**
```bash
PORT=8080 npm run dev
```

**Option B: Run with sudo (not recommended)**
```bash
sudo PORT=5000 npm run dev
```

**Option C: Change system permissions (advanced)**
```bash
sudo codesign --force --sign - $(which node)
```

---

## 📋 Complete Checklist

Before uploading files:

- [ ] Backend terminal is open and running
- [ ] Backend shows: "🚀 Server running on port 5000"
- [ ] Frontend .env points to correct port
- [ ] OpenAI API key is in backend/.env
- [ ] curl test returns healthy status
- [ ] Browser console shows no CORS errors

---

## 🎯 Why This Happens

**Previously working:** Your backend was running in a different session

**Now not working:** Backend stopped/crashed and needs restart

**Permanent fix:** Keep backend terminal open while using the app

---

## 💡 Pro Tips

1. **Keep backend terminal visible** - You'll see real-time logs
2. **Check backend logs** - Shows AI processing details
3. **Use separate terminal tabs** - One for backend, one for commands
4. **Add API key once** - It persists in .env file

---

## 🚀 Quick Commands Reference

```bash
# Start backend (from project root)
cd backend && PORT=5000 npm run dev

# Or use the helper script
./start-backend.sh

# Test backend
curl http://localhost:5000/health

# View backend logs
# (just look at the terminal where backend is running)

# Stop backend
# Press Ctrl+C in backend terminal
```

---

## ✅ Success Indicators

Backend running correctly:
```
✅ Terminal shows: "🚀 Server running on port 5000"
✅ curl test returns: {"status":"healthy"}
✅ No "EPERM" or permission errors
```

File upload working:
```
✅ Progress bar appears during upload
✅ "AI Processing..." message shows
✅ Dashboard loads with green "AI-Generated" banner
✅ Charts render with your file data
```

---

## 📞 Still Having Issues?

1. **Check browser console** (F12) for error messages
2. **Check backend terminal** for crash logs
3. **Verify file format** (CSV, XLSX, JSON, PDF, DOCX, TXT)
4. **Verify file size** (< 50MB)
5. **Try sample files first** (sample-data.csv, sample-data.json)

---

## 🎉 After Fix

Once backend is running, everything will work:

✅ File uploads process correctly  
✅ AI extracts data from documents  
✅ Dynamic dashboards generate  
✅ Text refinement works  
✅ All charts render properly  

**The issue is simply that the backend needs to be manually started!**

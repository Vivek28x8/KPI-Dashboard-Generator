# ⚠️ URGENT: Fix "Fetch Failed" Error

## 🔴 Problem

**Error:** "fetch failed" when uploading files  
**Cause:** Backend server is not running  
**Status:** Backend stopped due to system permissions

---

## ✅ SOLUTION (Choose One)

### Option 1: Quick Fix (Recommended - 1 minute)

Open a **NEW TERMINAL** and run:

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
./start-backend-improved.sh
```

This script will:
- ✅ Find an available port automatically
- ✅ Update frontend configuration
- ✅ Start the backend server
- ✅ Show you the correct URLs

**Leave this terminal open!**

### Option 2: Manual Start

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"

# Try port 5000
PORT=5000 npm run dev

# If that fails, try 5001
PORT=5001 npm run dev

# Or any other port like 8080
PORT=8080 npm run dev
```

Then update frontend `.env`:
```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
echo "VITE_API_URL=http://localhost:YOUR_PORT" > .env
```

---

## 🔐 CRITICAL: Add Your OpenAI API Key

**Without this, file uploads will fail!**

1. Edit the backend .env file:
```bash
nano "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/.env"
```

2. Replace the placeholder:
```
OPENAI_API_KEY=sk-YOUR-ACTUAL-OPENAI-KEY-HERE
```

3. Get your key from: https://platform.openai.com/api-keys

4. Save and restart backend (Ctrl+X, Y, Enter)

---

## ✅ Verify It's Working

### Step 1: Check Backend

In a new terminal:
```bash
curl http://localhost:5000/health
```

✅ **Working:** Returns `{"status":"healthy","timestamp":"..."}`  
❌ **Not Working:** "Connection refused" - backend not running

### Step 2: Check Browser

1. Open: http://localhost:3003/
2. Open Developer Console (F12)
3. Look for errors

✅ **Working:** No CORS or network errors  
❌ **Not Working:** Red errors about localhost connection

### Step 3: Test Upload

1. Click "Generate Dashboard"
2. Click "Upload File"
3. Upload `sample-data.csv`

✅ **Working:** Progress bar → "AI Processing" → Dashboard loads  
❌ **Not Working:** "fetch failed" or network error

---

## 🎯 What Went Wrong

### Before
- Backend was running from a previous session
- File uploads worked fine
- Everything connected properly

### Now
- Backend process ended/crashed
- Frontend can't reach backend API
- File uploads fail with "fetch failed"

### Fix
- **Simply restart the backend** - that's it!
- The code is fine, just needs the server running

---

## 📋 Complete Checklist

Fix the error completely:

1. **Backend Terminal**
   - [ ] New terminal open
   - [ ] Backend running (`./start-backend-improved.sh`)
   - [ ] Shows: "🚀 Server running on port XXXX"
   - [ ] No permission/EPERM errors

2. **Configuration**
   - [ ] OpenAI API key in backend/.env
   - [ ] Frontend .env points to correct port
   - [ ] Both files saved

3. **Verification**
   - [ ] curl test returns healthy status
   - [ ] Browser console: no errors
   - [ ] Frontend shows correct API URL

4. **Test**
   - [ ] Upload sample-data.csv
   - [ ] Progress bar appears
   - [ ] Dashboard generates successfully

---

## 🚨 Common Mistakes

### ❌ Wrong: Trying to fix code
The code is fine! You don't need to modify any files.

### ✅ Right: Start the backend
Just run the backend server in a terminal.

### ❌ Wrong: Closing backend terminal
Backend must stay running while using the app.

### ✅ Right: Keep terminal open
Leave the backend terminal open and visible.

### ❌ Wrong: Forgetting API key
File uploads need OpenAI API to process documents.

### ✅ Right: Add your API key once
Configure it in backend/.env file.

---

## 🎉 After Following This Guide

Once backend is running with your API key:

✅ **File Upload:** Works perfectly  
✅ **AI Processing:** Analyzes documents  
✅ **Dynamic Dashboard:** Generates charts  
✅ **Text Refinement:** Corrects typos  
✅ **All Features:** Fully functional  

**The "fetch failed" error will be gone!**

---

## 💡 Remember

**Key Points:**
1. Backend must be running (in a terminal)
2. OpenAI API key must be configured
3. Frontend must point to correct backend port
4. Keep backend terminal open while using app

**That's it! Simple as that.**

---

## 📞 Quick Help

### "I ran the script but still get errors"

**Check:**
```bash
# Is backend actually running?
lsof -ti:5000
# Should show a process ID number

# Can I reach it?
curl http://localhost:5000/health
# Should return JSON response
```

### "Backend starts but upload still fails"

**Check OpenAI API key:**
```bash
cat backend/.env | grep OPENAI_API_KEY
# Should show your actual key, not placeholder
```

### "Different error now"

**Check browser console (F12):**
- CORS error → Backend not configured correctly
- Network error → Backend not reachable
- 400/500 error → OpenAI API issue

---

## 🎯 Bottom Line

**The fix is simple:**

1. Open terminal
2. Run: `./start-backend-improved.sh`
3. Add OpenAI API key if prompted
4. Keep terminal open
5. Use the app!

**That's all!** 🎉

---

**For detailed help:** See [FIX_FETCH_ERROR.md](./FIX_FETCH_ERROR.md)

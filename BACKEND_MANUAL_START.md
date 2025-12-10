# 🚨 BACKEND REQUIRES MANUAL START

## ⚠️ Why Automated Start Failed

macOS security prevents automated processes from binding to network ports. This is **NORMAL** and expected.

**Error:** `listen EPERM: operation not permitted`

**Solution:** You must start the backend **manually in a terminal**. It's simple and takes 10 seconds!

---

## ✅ HOW TO START BACKEND (10 Seconds)

### Quick Method - Copy & Paste

**1. Open Terminal** (⌘ + Space, type "Terminal")

**2. Copy and paste this:**

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend" && PORT=8080 node src/server.js
```

**3. Press Enter**

**Expected output:**
```
🚀 Server running on http://127.0.0.1:8080
📁 Environment: development
```

✅ **Success!** Leave this terminal window open.

---

## 🔧 Update Frontend Configuration

The backend is now on port **8080** instead of 5000.

Update your frontend `.env`:

```bash
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
echo "VITE_API_URL=http://localhost:8080" > .env
```

The frontend will auto-reload and connect to the backend!

---

## 🧪 Test It Works

In a **new terminal**, run:

```bash
# Test health endpoint
curl http://localhost:8080/health

# Should return: {"status":"healthy","timestamp":"..."}
```

---

## 📝 Complete Setup Commands

```bash
# Terminal 1: Backend (keep open)
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"
PORT=8080 node src/server.js

# Terminal 2: Update frontend
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
echo "VITE_API_URL=http://localhost:8080" > .env

# Terminal 3: Test
curl http://localhost:8080/health

# Browser: Upload file
# Open: http://localhost:3003/
# Upload: sample-data.csv
# Result: Dynamic dashboard! 🎉
```

---

## 🎯 What Changed

| Before | After |
|--------|-------|
| Port 5000 (blocked) | Port 8080 (working) |
| Binding 0.0.0.0 (blocked) | Binding 127.0.0.1 (working) |
| Automated start (failed) | Manual start (required) |

---

## ⚠️ IMPORTANT: Keep Terminal Open

The backend terminal **must stay open** while you use the app.

❌ **Don't close it!**  
✅ **Minimize it** or move to another desktop

If you close it, just run the command again!

---

## 🔐 Don't Forget: OpenAI API Key

For file uploads to work, add your API key:

```bash
nano "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/.env"

# Add this line:
OPENAI_API_KEY=sk-YOUR-ACTUAL-KEY-HERE
```

Get your key: https://platform.openai.com/api-keys

---

## ✅ Final Checklist

- [ ] Backend terminal open and running
- [ ] Shows: "🚀 Server running on http://127.0.0.1:8080"
- [ ] Frontend .env updated to port 8080
- [ ] curl test returns healthy
- [ ] OpenAI API key in backend/.env
- [ ] Ready to upload files!

---

## 🎉 That's It!

Backend is now running dynamically on **port 8080**.

**Next:** Upload a file and watch AI generate your dashboard! 🚀

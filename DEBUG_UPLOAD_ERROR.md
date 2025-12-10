# 🔧 Debugging "Failed to process document" Error

## 📊 What This Error Means

✅ **Good News:** Backend is running and receiving your file  
❌ **Problem:** Backend can't process the document

---

## 🔍 Most Common Causes

### 1. Missing OpenAI API Key (90% of cases)

Check if you added your API key:

```bash
cat backend/.env | grep OPENAI_API_KEY
```

**If you see:** `OPENAI_API_KEY=your_openai_api_key_here`  
➡️ **You need to add your real API key!**

**Fix:**
```bash
nano backend/.env
```

Change:
```
OPENAI_API_KEY=your_openai_api_key_here
```

To:
```
OPENAI_API_KEY=sk-YOUR-ACTUAL-KEY-HERE
```

**Get your key:** https://platform.openai.com/api-keys

**Then restart backend:**
- Press Ctrl+C in backend terminal
- Run: `PORT=8080 node src/server.js` again

---

### 2. Check Backend Logs

**Look at the terminal where backend is running.** You should see error details like:

```
Error: OpenAI API key not configured
```
OR
```
LLM Analysis Error: 401 Unauthorized
```
OR
```
Insufficient data in document
```

**Copy the error message and I can help you fix it!**

---

### 3. Empty or Corrupted File

Test with our sample file first:

```bash
curl -X POST http://localhost:8080/api/upload \
  -F "file=@/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/sample-data.csv"
```

If this works → Your xlsx file might be empty or corrupted  
If this fails → Backend configuration issue

---

## 🧪 Quick Diagnostic Commands

Run these in a new terminal:

```bash
# 1. Check if backend is running
curl http://localhost:8080/health

# 2. Check API key is set
grep OPENAI_API_KEY "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/.env"

# 3. Test with sample file
curl -X POST http://localhost:8080/api/upload \
  -F "file=@/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/sample-data.csv"

# 4. Check supported formats
curl http://localhost:8080/api/supported-formats
```

---

## 🔐 How to Add OpenAI API Key (Step-by-Step)

1. **Get your API key:**
   - Go to: https://platform.openai.com/api-keys
   - Click "Create new secret key"
   - Copy the key (starts with `sk-`)

2. **Add to backend:**
   ```bash
   cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"
   nano .env
   ```

3. **Edit the file:**
   - Find: `OPENAI_API_KEY=your_openai_api_key_here`
   - Replace with: `OPENAI_API_KEY=sk-proj-YOUR-ACTUAL-KEY`

4. **Save:**
   - Press: Ctrl+X
   - Press: Y
   - Press: Enter

5. **Restart backend:**
   - Go to backend terminal
   - Press: Ctrl+C
   - Run: `PORT=8080 node src/server.js`

---

## 📋 Checklist

- [ ] OpenAI API key added to backend/.env
- [ ] API key starts with `sk-` (not placeholder)
- [ ] Backend restarted after adding key
- [ ] Backend terminal shows no errors
- [ ] Sample file (sample-data.csv) works
- [ ] Your xlsx file has actual data

---

## 🐛 Specific Error Messages

### "OpenAI API key not configured"
➡️ Add your API key to backend/.env

### "API quota exceeded"
➡️ Check your OpenAI billing: https://platform.openai.com/usage

### "Insufficient data in document"
➡️ Your file is empty or has no readable data

### "Failed to parse LLM response"
➡️ OpenAI API error - check your key is valid

### "File type not supported"
➡️ Make sure file is: CSV, XLSX, JSON, PDF, DOCX, or TXT

---

## 🎯 Next Steps

1. **Check backend terminal** - What's the exact error?
2. **Verify API key** - Is it in backend/.env?
3. **Test sample file** - Does sample-data.csv work?
4. **Share error** - Tell me what error you see in backend logs

---

## 💡 Pro Tip

The backend terminal will show you EXACTLY what went wrong. Look for:
- Red error messages
- "Error:" lines
- Stack traces

**Copy that error and I can give you the exact fix!**

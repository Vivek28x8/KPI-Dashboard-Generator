# 🚀 Gemini AI Refine - Quick Reference Card

## ⚡ Quick Setup (3 Steps)

```bash
# 1. Install package
cd backend && npm install @google/generative-ai

# 2. Add API key to .env
echo "GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM" >> .env

# 3. Restart server
npm run dev
```

**OR** use automated script:
```bash
./setup-gemini.sh
```

---

## 🎯 How It Works

```
User types messy text
        ↓
Clicks "Refine" button ✨
        ↓
Gemini AI processes
        ↓
Clean text appears!
```

---

## 📋 API Quick Test

```bash
curl -X POST http://localhost:5000/api/refine \
  -H "Content-Type: application/json" \
  -d '{"text":"show me revanue","aiProvider":"gemini"}'
```

**Expected:**
```json
{
  "success": true,
  "refinedText": "Show revenue performance...",
  "aiProvider": "gemini"
}
```

---

## 🔍 Verify Setup

✅ **Backend logs should show:**
```
🤖 Using Gemini AI refinement...
✅ Gemini AI refinement successful
```

✅ **Frontend should show:**
```
✅ "Text refined successfully!"
```

---

## 🐛 Quick Troubleshooting

| Issue | Solution |
|-------|----------|
| "Failed to refine" | Check API key in `.env` |
| Button loading forever | Check backend is running on :5000 |
| Using local refinement | Verify GEMINI_API_KEY in `.env` |
| Package not found | Run `npm install @google/generative-ai` |

---

## 📊 Example Transformations

| Before | After |
|--------|-------|
| `show revanue` | `Show revenue performance and key metrics.` |
| `custmer data` | `Show customer data with insights.` |
| `november info` | `Show November month analytics.` |

---

## 📁 New Files

```
backend/src/services/analysis/refineGemini.js  ← Main service
GEMINI_INTEGRATION_GUIDE.md                    ← Full docs
GEMINI_REFINE_SUMMARY.md                       ← Summary
setup-gemini.sh                                ← Auto setup
QUICK_REFERENCE.md                             ← This file
```

---

## 🔐 Environment Variables

**Required:**
```bash
GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM
DEFAULT_AI_PROVIDER=gemini
```

**Optional:**
```bash
OPENAI_API_KEY=your_key_here  # Fallback
```

---

## 🧪 Test Checklist

- [ ] Package installed (`npm list @google/generative-ai`)
- [ ] API key in `.env` file
- [ ] Backend running on port 5000
- [ ] Frontend shows Refine button
- [ ] Clicking button shows loading state
- [ ] Refined text appears
- [ ] Toast shows success message
- [ ] Backend logs show Gemini usage

---

## 📞 Quick Links

- **Get API Key:** https://makersuite.google.com/app/apikey
- **Gemini Docs:** https://ai.google.dev/docs
- **Full Guide:** `GEMINI_INTEGRATION_GUIDE.md`

---

## 💡 Pro Tips

1. **Free Tier Limits:**
   - 60 requests/minute
   - 1,500 requests/day
   - No credit card required!

2. **Fallback System:**
   - Gemini fails → Local refinement kicks in
   - Always returns something

3. **Switch AI Provider:**
   ```typescript
   refineText(text, 'openai', true)  // Use OpenAI instead
   ```

4. **Disable Enhancement:**
   ```typescript
   refineText(text, 'gemini', false)  // Basic refinement only
   ```

---

## ✅ Status

**Implementation:** COMPLETE ✅  
**Status:** READY TO USE 🚀  
**Setup Time:** < 2 minutes  

---

**Your Refine button now uses Google's latest AI!** 🎉

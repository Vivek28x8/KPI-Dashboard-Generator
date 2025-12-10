# 🔧 Gemini AI Integration - Setup Guide

## ✨ Overview

The **Refine Button** now uses **Google Gemini AI** to improve user prompts for dashboard generation. Gemini offers a **FREE tier** with generous limits, making it perfect for development and testing.

---

## 📦 Installation Steps

### Step 1: Install Gemini AI Package

```bash
cd backend
npm install @google/generative-ai
```

### Step 2: Get Your Gemini API Key

1. Visit: https://makersuite.google.com/app/apikey
2. Sign in with your Google account
3. Click **"Get API Key"** or **"Create API Key"**
4. Copy your API key (starts with `AIzaSy...`)

**Note:** The provided API key in your message:
```
AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM
```

### Step 3: Add API Key to Environment

Create/update `backend/.env` file:

```bash
# AI Provider Configuration
GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM
DEFAULT_AI_PROVIDER=gemini

# Optional: OpenAI fallback
OPENAI_API_KEY=your_openai_key_here
OPENAI_MODEL=gpt-4o-mini

# Server Configuration
PORT=5000
NODE_ENV=development
```

### Step 4: Restart Backend Server

```bash
cd backend
npm run dev
```

You should see:
```
🚀 Server running on http://127.0.0.1:5000
📁 Environment: development
```

---

## 🎯 How It Works

### User Flow:

1. **User enters prompt** in the text area:
   ```
   "show me revanue by region for last 3 months"
   ```

2. **User clicks "Refine" button** ✨

3. **Frontend calls API:**
   ```typescript
   const response = await apiRefineText(userInput);
   ```

4. **Backend processes with Gemini:**
   ```javascript
   // backend/src/services/analysis/refineGemini.js
   const result = await model.generateContent(prompt);
   const refinedText = result.response.text();
   ```

5. **Refined text replaces input:**
   ```
   "Show revenue by region for the last 3 months."
   ```
   - Fixed spelling: "revanue" → "revenue"
   - Proper capitalization
   - Better formatting
   - Added period

---

## 🔥 Features

### 1. **Intelligent Refinement**
- Fixes spelling errors
- Improves grammar
- Makes text professional
- Adds proper formatting

### 2. **Dashboard-Specific Enhancement**
- Makes time periods explicit (e.g., "Q1 2024", "last 6 months")
- Specifies metric types (revenue, users, churn rate)
- Adds relevant groupings (by region, by product)
- Suggests chart types when appropriate

### 3. **Fallback Strategy**
```
Gemini AI (primary)
    ↓ (if fails)
Local Refinement (fallback)
    ↓
Always returns something!
```

---

## 📊 API Endpoint

### **POST** `/api/refine`

**Request Body:**
```json
{
  "text": "show me revanue by region for last 3 months",
  "aiProvider": "gemini",
  "enhanceDashboard": true
}
```

**Response:**
```json
{
  "success": true,
  "refinedText": "Show revenue by region for the last 3 months.",
  "originalText": "show me revanue by region for last 3 months",
  "originalLength": 48,
  "refinedLength": 51,
  "aiProvider": "gemini",
  "enhanced": true
}
```

---

## 🧪 Testing

### Test 1: Basic Refinement
```bash
curl -X POST http://localhost:5000/api/refine \
  -H "Content-Type: application/json" \
  -d '{
    "text": "show me revanue by region",
    "aiProvider": "gemini"
  }'
```

**Expected Output:**
```json
{
  "success": true,
  "refinedText": "Show revenue by region.",
  ...
}
```

### Test 2: Dashboard Enhancement
```bash
curl -X POST http://localhost:5000/api/refine \
  -H "Content-Type: application/json" \
  -d '{
    "text": "custmer chrun rate for q1",
    "aiProvider": "gemini",
    "enhanceDashboard": true
  }'
```

**Expected Output:**
```json
{
  "success": true,
  "refinedText": "Show customer churn rate for Q1 2024 with month-over-month trends.",
  ...
}
```

### Test 3: Fallback to Local
```bash
# Remove GEMINI_API_KEY from .env temporarily
curl -X POST http://localhost:5000/api/refine \
  -H "Content-Type: application/json" \
  -d '{
    "text": "show revanue data",
    "aiProvider": "gemini"
  }'
```

**Expected Behavior:**
- Console shows: `💻 Using local refinement (no Gemini API key)...`
- Still returns refined text (basic corrections)

---

## 🎨 Frontend Integration

The Refine button is already integrated in `KPIInputPage.tsx`:

```typescript
// Line 115-157
const handleRephrase = async () => {
  const userInput = input.trim();
  
  if (!userInput) {
    toast.error('Please enter text to rephrase.');
    return;
  }
  
  setIsRephrasing(true);
  
  try {
    // Calls backend API with Gemini
    const response = await apiRefineText(userInput);
    
    if (response.success && response.refinedText) {
      setInput(response.refinedText);
      toast.success('Text refined successfully!');
    }
  } catch (error) {
    toast.error('Failed to refine text with AI.');
    // Falls back to local refinement
    const localRefined = rephraseText(userInput);
    setInput(localRefined);
  } finally {
    setIsRephrasing(false);
  }
};
```

**Button UI:**
```tsx
<Button 
  variant="outline" 
  onClick={handleRephrase}
  disabled={isRephrasing}
>
  <Sparkles className="size-4 mr-2" />
  {isRephrasing ? 'Refining...' : 'Refine'}
</Button>
```

---

## 💡 Example Refinements

| Original Input | Refined Output |
|----------------|----------------|
| `show me revanue` | `Show revenue performance and key metrics.` |
| `custmer chrun rate` | `Show customer churn rate with trends.` |
| `genrate dashbord for sales` | `Generate comprehensive sales dashboard with revenue, conversions, and trends.` |
| `november data` | `Show November month analytics and insights.` |
| `q1 2024 performance` | `Show Q1 2024 performance metrics with quarter-over-quarter comparison.` |

---

## 🔐 Security Notes

1. **API Key Storage:**
   - ✅ Store in `.env` file (NOT committed to git)
   - ✅ `.gitignore` includes `.env`
   - ❌ Never hardcode API keys in source code

2. **Rate Limits:**
   - Gemini Free Tier: 60 requests per minute
   - Backend includes error handling for rate limits
   - Falls back to local refinement if API fails

3. **Data Privacy:**
   - User prompts are sent to Gemini API
   - No sensitive data stored by Google
   - Review Google's privacy policy if needed

---

## 🐛 Troubleshooting

### Issue 1: "Failed to refine text with AI"

**Cause:** Invalid or missing API key

**Solution:**
```bash
# Check .env file
cat backend/.env | grep GEMINI_API_KEY

# Should show: GEMINI_API_KEY=AIzaSy...
# If not, add it and restart server
```

### Issue 2: "CORS Error"

**Cause:** Frontend and backend on different ports

**Solution:**
```javascript
// backend/src/server.js
app.use(cors({
  origin: 'http://localhost:5173',  // Vite dev server
  credentials: true
}));
```

### Issue 3: "Package not found"

**Cause:** Gemini package not installed

**Solution:**
```bash
cd backend
npm install @google/generative-ai
npm run dev
```

### Issue 4: Refine button shows loading forever

**Check backend logs:**
```bash
cd backend
npm run dev
# Watch for errors in console
```

**Check browser console:**
```
F12 → Console tab
# Look for network errors
```

---

## 📈 Monitoring & Logs

### Backend Logs to Watch:

```bash
# Gemini AI being used
🤖 Using Gemini AI refinement...
✅ Gemini AI refinement successful
Original: show me revanue
Refined: Show revenue performance and key metrics.

# Fallback to local
💻 Using local refinement (no Gemini API key)...

# Errors
❌ Gemini AI Refine Error: Invalid API key
⚠️ Falling back to local refinement
```

### Frontend Toasts:

- ✅ `Text refined successfully!` - Gemini worked
- ⚠️ `Text refined locally!` - Fallback used
- ❌ `Failed to refine text.` - Both failed

---

## 🚀 Advanced Configuration

### Switch to OpenAI (Optional)

**In .env:**
```bash
DEFAULT_AI_PROVIDER=openai
OPENAI_API_KEY=sk-your-key-here
```

**In frontend API call:**
```typescript
const response = await apiRefineText(userInput, 'openai', true);
```

### Disable Dashboard Enhancement

```typescript
const response = await apiRefineText(userInput, 'gemini', false);
```

---

## 📞 Support

**Issues?**
1. Check backend logs: `npm run dev`
2. Check browser console (F12)
3. Verify API key is correct
4. Test with curl commands above

**Documentation:**
- Gemini AI Docs: https://ai.google.dev/docs
- Google AI Studio: https://makersuite.google.com/

---

## ✅ Verification Checklist

- [ ] Gemini package installed (`@google/generative-ai`)
- [ ] API key added to `backend/.env`
- [ ] Backend server restarted
- [ ] Frontend shows "Refine" button
- [ ] Clicking Refine button shows loading state
- [ ] Refined text appears in input field
- [ ] Toast notification appears
- [ ] Backend logs show Gemini usage
- [ ] Fallback works if API key removed

---

**Status:** ✅ Ready to Use  
**Last Updated:** December 9, 2025  
**Version:** 1.0



# AI KPI Dashboard App

An **AI-powered dynamic KPI dashboard** that transforms documents into interactive visualizations with real-time insights.

🎯 **Now with Dynamic Data!** Upload CSV, Excel, PDF, Word, JSON, or text files and watch AI generate beautiful dashboards automatically.

---

## ✨ Features

- 🤖 **AI-Powered Analysis** - OpenAI GPT extracts metrics from documents
- 📊 **Dynamic Dashboards** - Auto-generates KPIs and charts from real data
- 📁 **6 File Formats** - CSV, XLSX, JSON, PDF, DOCX, TXT
- 📈 **5 Chart Types** - Line, Bar, Pie, Table, Text cards
- ✨ **Text Refinement** - AI improves your KPI descriptions
- 🎨 **Beautiful UI** - Glassmorphism design with smooth animations
- 🔄 **Real-time Updates** - Live data processing with progress indicators

---

## 🚀 Quick Start (2 Minutes)

### 1. Start Backend
```bash
cd backend
npm install
cp .env.example .env
# Add your OpenAI API key to .env
npm run dev
```

### 2. Start Frontend
```bash
npm install
npm run dev
```

### 3. Test It!
1. Open http://localhost:5173
2. Click **"Generate Dashboard"**
3. Upload `sample-data.csv` (provided)
4. See your AI-generated dashboard! 🎉

**📖 For detailed setup:** See [QUICKSTART.md](./QUICKSTART.md)

---

## 📚 Documentation

| Guide | Purpose | Time |
|-------|---------|------|
| [**QUICKSTART.md**](./QUICKSTART.md) | Get started in 2 minutes | 2 min |
| [**SETUP.md**](./SETUP.md) | Complete setup instructions | 10 min |
| [**VISUAL_GUIDE.md**](./VISUAL_GUIDE.md) | Visual UI walkthrough | 5 min |
| [**IMPLEMENTATION.md**](./IMPLEMENTATION.md) | Technical details | 15 min |
| [**SUMMARY.md**](./SUMMARY.md) | Implementation summary | 10 min |

---

## 🎯 What You Can Do

### Upload & Analyze
- ✅ Upload documents (CSV, XLSX, PDF, DOCX, JSON, TXT)
- ✅ AI extracts metrics automatically
- ✅ Generate KPI cards and charts
- ✅ View document summaries and insights

### Visualize Data
- ✅ Dynamic line charts (time series)
- ✅ Dynamic bar charts (categories)
- ✅ Dynamic pie charts (distribution)
- ✅ Data tables with pagination
- ✅ Text cards with summaries

### AI Features
- ✅ Natural language KPI input
- ✅ AI text refinement
- ✅ Automatic chart type selection
- ✅ Document type detection

---

## 🏗️ Tech Stack

**Frontend:** React 18 + TypeScript + Vite + Tailwind CSS + Recharts  
**Backend:** Node.js + Express + OpenAI API  
**UI Components:** Radix UI + shadcn/ui (40+ components)

---

## 📊 Sample Files Included

- **sample-data.csv** - Revenue and user metrics (ready to upload)
- **sample-data.json** - Sales performance data (ready to upload)

---

## 🔧 Environment Setup

### Backend `.env`
```bash
OPENAI_API_KEY=sk-your-key-here
PORT=5000
NODE_ENV=development
```

### Frontend `.env`
```bash
VITE_API_URL=http://localhost:5000
```

---

## 🎨 Project Structure

```
AI-KPI-Dashboard/
├── backend/           # Node.js backend with AI processing
├── src/
│   ├── components/    # React components
│   ├── services/      # API client (api.ts)
│   └── App.tsx        # Main application
├── sample-data.*      # Test files
└── *.md              # Documentation
```

---

## 🧪 Testing

1. **Upload sample CSV**: Instant dashboard with charts
2. **AI text refinement**: Fix typos and improve clarity
3. **Multiple file formats**: Test with PDF, Excel, JSON
4. **Error handling**: Try invalid files to see graceful errors

---

## 📈 What's New (Dynamic Features)

✅ Real backend integration for file uploads  
✅ AI-powered document analysis (OpenAI GPT)  
✅ Dynamic KPI card generation  
✅ Multiple chart types (5 types supported)  
✅ Document summary extraction  
✅ Key findings display  
✅ Progress indicators and loading states  
✅ Comprehensive error handling  
✅ Fallback to static demo data  

---

## 🤝 Support

- 📖 Check [QUICKSTART.md](./QUICKSTART.md) for common issues
- 🔍 Review browser console for frontend errors
- 🖥️ Check backend terminal for server logs
- 📝 See [SETUP.md](./SETUP.md) for troubleshooting

---

## 📄 License

MIT

---

## 🌟 Original Design

This is a code bundle for AI KPI Dashboard App.  
Original Figma: https://www.figma.com/design/GuGnBaAvTIbMaLzB0NDqGf/AI-KPI-Dashboard-App

---

**Built with ❤️ using React, TypeScript, and OpenAI**

  
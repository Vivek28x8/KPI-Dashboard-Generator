# Setup Instructions - AI KPI Dashboard

This guide will help you set up and run the AI KPI Dashboard application with dynamic data functionality.

## Prerequisites

- Node.js 18+ installed
- npm or yarn package manager
- OpenAI API key (for AI-powered features)

## Quick Start

### 1. Backend Setup

```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Create .env file
cp .env.example .env

# Add your OpenAI API key to .env
# OPENAI_API_KEY=sk-your-api-key-here

# Start the backend server
npm run dev
```

The backend will run on `http://localhost:5000`

### 2. Frontend Setup

```bash
# Navigate to project root (where package.json is)
cd ..

# Install dependencies
npm install

# Create .env file for frontend
cp .env.example .env

# The default VITE_API_URL=http://localhost:5000 should work

# Start the frontend development server
npm run dev
```

The frontend will run on `http://localhost:5173` (or another port if 5173 is busy)

## Environment Variables

### Backend (.env in /backend)

```
PORT=5000
NODE_ENV=development
OPENAI_API_KEY=sk-your-actual-api-key-here
OPENAI_MODEL=gpt-4o-mini
MAX_FILE_SIZE=52428800
```

### Frontend (.env in root)

```
VITE_API_URL=http://localhost:5000
```

## Features Implemented

### 🎯 Dynamic Data Functionality

1. **File Upload with AI Processing**
   - Upload PDF, DOCX, CSV, XLSX, JSON, or TXT files
   - AI automatically extracts metrics, charts, and insights
   - Real-time progress indicators
   - Error handling with user-friendly messages

2. **AI Text Refinement**
   - Natural language KPI input
   - AI-powered text refinement
   - Fallback to local refinement if API fails

3. **Dynamic Dashboard Rendering**
   - KPI cards from uploaded documents
   - Multiple chart types (Line, Bar, Pie, Table, Text)
   - Auto-generated from document content
   - Intelligent chart type selection

4. **Data Source Integration**
   - Database connections (placeholder UI)
   - API integrations (placeholder UI)
   - File uploads (fully functional)

## Testing the Dynamic Features

### Upload a Document

1. Click "Generate Dashboard" from the landing page
2. Choose "Upload File" tab
3. Drag and drop or select a file:
   - CSV with metrics/data
   - Excel spreadsheet
   - PDF report
   - Word document
   - JSON data file
4. Wait for processing (AI will analyze the document)
5. View the generated dashboard with real data from your file

### Sample Test Files

Create sample files to test:

**sample.csv:**
```csv
Month,Revenue,Users,Conversion Rate
January,65000,18500,3.2
February,72000,19800,3.5
March,68000,21200,3.1
April,81000,22100,3.8
May,89000,23500,4.1
June,95000,24831,3.8
```

**sample.json:**
```json
{
  "metrics": {
    "revenue": "$847,562",
    "active_users": 24831,
    "churn_rate": "2.4%",
    "conversion": "3.8%"
  },
  "time_series": [
    {"month": "Jan", "value": 65000},
    {"month": "Feb", "value": 72000},
    {"month": "Mar", "value": 68000}
  ]
}
```

## API Endpoints

### Backend API

- `POST /api/upload` - Upload document and generate dashboard
- `POST /api/refine` - Refine text using AI
- `GET /api/supported-formats` - Get list of supported file formats
- `GET /health` - Health check

## Troubleshooting

### Backend won't start
- Check if port 5000 is available
- Verify OpenAI API key is set in backend/.env
- Run `npm install` in backend directory

### Frontend can't connect to backend
- Verify backend is running on port 5000
- Check VITE_API_URL in frontend .env file
- Check browser console for CORS errors

### File upload fails
- Check file size (max 50MB)
- Verify file format is supported
- Check backend logs for errors
- Ensure OpenAI API key has sufficient quota

### AI features not working
- Verify OpenAI API key is valid
- Check API quota/billing
- Review backend logs for error messages

## Project Structure

```
AI-KPI-Dashboard/
├── backend/               # Node.js backend
│   ├── src/
│   │   ├── server.js     # Express server
│   │   ├── routes/       # API routes
│   │   ├── controllers/  # Request handlers
│   │   └── services/     # Business logic
│   └── .env              # Backend environment variables
├── src/                  # React frontend
│   ├── components/       # React components
│   ├── services/         # API client (api.ts)
│   └── App.tsx          # Main app
└── .env                 # Frontend environment variables
```

## Development Tips

1. **Keep both terminals open**: One for backend, one for frontend
2. **Check logs**: Backend logs show AI processing steps
3. **Use toast notifications**: Frontend shows user-friendly error messages
4. **Test with different file types**: Each extractor handles formats differently

## Production Deployment

### Backend
```bash
cd backend
npm run build  # If you have a build script
npm start      # Production mode
```

### Frontend
```bash
npm run build
# Deploy the 'dist' folder to your hosting service
```

Update environment variables for production:
- Backend: Set production OpenAI key, adjust PORT
- Frontend: Set VITE_API_URL to your deployed backend URL

## Support

For issues or questions:
- Check browser console for frontend errors
- Check backend terminal for server errors
- Review OpenAI API documentation for API-related issues

## Next Steps

- Connect to real databases
- Implement API integrations
- Add user authentication
- Implement data caching
- Add more chart types
- Export dashboard to PDF

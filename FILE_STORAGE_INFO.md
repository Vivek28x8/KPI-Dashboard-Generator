# 📂 File Storage Information

## 🗂️ Current Storage Method: **LOCAL FILESYSTEM** (Not Database)

Your uploaded Excel files are stored **locally on your computer**, not in any database.

---

## 📍 Storage Location

**Directory:** 
```
/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/uploads/
```

**Files Currently Stored:**
```bash
1765267322961-101501847-dashboard_kpi_2024.xlsx  (uploaded Dec 9, 13:32)
1765269364447-604725528-dashboard_kpi_2024.xlsx  (uploaded Dec 9, 14:06)
```

---

## 🔧 How It Works

### 1. **File Upload Process:**

When you upload a file through the frontend:

```
1. Frontend sends file via FormData
   ↓
2. Backend receives file (Express + Multer)
   ↓
3. File is saved to: backend/uploads/
   ↓
4. Unique filename generated: {timestamp}-{random}-{original_name}
   ↓
5. File is processed (parsed, analyzed)
   ↓
6. Dashboard data is returned to frontend
   ↓
7. Original file remains in uploads/ folder
```

### 2. **File Storage Configuration:**

From `backend/src/routes/uploadRoute.js`:

```javascript
// Multer configuration
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, uploadsDir);  // Saves to backend/uploads/
  },
  filename: (req, file, cb) => {
    const uniqueSuffix = Date.now() + "-" + Math.round(Math.random() * 1e9);
    cb(null, `${uniqueSuffix}-${file.originalname}`);
  },
});

const upload = multer({
  storage,
  limits: {
    fileSize: 50 * 1024 * 1024, // 50MB max file size
  }
});
```

**Breakdown:**
- **Storage Type:** Disk storage (local filesystem)
- **Location:** `backend/uploads/` directory
- **Filename Format:** `{timestamp}-{random_number}-{original_filename}`
- **Size Limit:** 50MB per file
- **Allowed Types:** `.csv`, `.xlsx`, `.json`, `.pdf`, `.docx`, `.txt`

---

## 🗄️ Database Status

**❌ NO DATABASE is currently configured or used**

The project does NOT use:
- ❌ MongoDB
- ❌ PostgreSQL
- ❌ MySQL
- ❌ SQLite
- ❌ Any other database

**Why?**

The current implementation focuses on:
- **Real-time processing:** Files are processed immediately
- **Stateless operation:** No need to store historical data
- **Simplicity:** No database setup required
- **Performance:** Direct file access is faster

---

## 📊 Data Flow

### Current Architecture:

```
Upload File
    ↓
[Local Storage]  ← You are here!
backend/uploads/
    ↓
[Parse & Process]
Extract data from file
    ↓
[Generate Dashboard]
Create KPIs, charts
    ↓
[Return JSON]
Send to frontend
    ↓
[Display]
Show in browser
```

**Important Notes:**
- Files are stored locally on disk
- Dashboard data is generated on-demand (not stored)
- Frontend receives JSON response (not stored)
- No persistent database storage

---

## 🔐 Security & Privacy

### Advantages of Local Storage:
- ✅ **Privacy:** Files stay on your local machine
- ✅ **Control:** You own and manage the files
- ✅ **No Cloud:** No external services involved
- ✅ **Fast Access:** Direct disk I/O

### Considerations:
- ⚠️ **Not Persistent:** Files are only stored temporarily
- ⚠️ **Manual Cleanup:** Old files remain until manually deleted
- ⚠️ **Single Server:** Files on one machine only (not distributed)

---

## 🧹 File Lifecycle

### What Happens to Uploaded Files:

| Stage | Action | Location | Duration |
|-------|--------|----------|----------|
| **Upload** | File received | `backend/uploads/` | Permanent* |
| **Process** | File parsed | Memory (RAM) | Temporary |
| **Response** | JSON sent | Frontend state | Session only |
| **Display** | Dashboard shown | Browser | Session only |

**Permanent:*** Files remain in `uploads/` folder until you manually delete them.

### To Clean Up Old Files:

```bash
# View all uploaded files
ls -lh "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/uploads/"

# Delete specific file
rm "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/uploads/FILENAME.xlsx"

# Delete all uploaded files
rm "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend/uploads/"*

# Or clear folder
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"
rm -rf uploads/*
```

---

## 🔄 If You Want Database Storage

If you want to **add database storage** in the future, you would need to:

### Option 1: MongoDB (NoSQL)
```javascript
// Store file metadata + dashboard data
{
  filename: "dashboard_kpi_2024.xlsx",
  uploadedAt: "2024-12-09T13:32:00Z",
  fileSize: 5977,
  dashboardData: { /* KPIs, charts, etc. */ },
  userPrompt: "Show January to March"
}
```

### Option 2: PostgreSQL/MySQL (SQL)
```sql
-- Store file metadata
CREATE TABLE uploads (
  id SERIAL PRIMARY KEY,
  filename VARCHAR(255),
  file_path VARCHAR(500),
  uploaded_at TIMESTAMP,
  file_size INTEGER
);

-- Store dashboard data
CREATE TABLE dashboards (
  id SERIAL PRIMARY KEY,
  upload_id INTEGER REFERENCES uploads(id),
  user_prompt TEXT,
  dashboard_json JSONB,
  created_at TIMESTAMP
);
```

### Required Changes:
1. Install database driver (e.g., `mongoose`, `pg`, `mysql2`)
2. Create database connection in backend
3. Update upload route to save metadata to DB
4. Store dashboard results in DB
5. Add API endpoints to retrieve historical data

**Current Status:** ❌ Not implemented (local storage only)

---

## 📋 Summary

| Question | Answer |
|----------|--------|
| **Where are files stored?** | Local filesystem: `backend/uploads/` |
| **Is a database used?** | ❌ No |
| **Are files deleted automatically?** | ❌ No (manual cleanup required) |
| **Is data backed up?** | ❌ No (local only) |
| **Can I retrieve past dashboards?** | ❌ No (generated on-demand only) |
| **Is my data private?** | ✅ Yes (stays on your machine) |
| **Max file size?** | 50MB |
| **Allowed file types?** | CSV, XLSX, JSON, PDF, DOCX, TXT |

---

## ✅ Recommendation

**For Current Use (Development/Testing):**
- ✅ Local storage is perfect
- ✅ Fast and simple
- ✅ No database setup needed

**For Production/Multi-User:**
- Consider adding database (MongoDB/PostgreSQL)
- Store file metadata + dashboard history
- Enable user accounts + file management
- Add automatic cleanup policies

---

**Your files are stored locally on your computer, not in any database!** 💾

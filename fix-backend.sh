#!/bin/bash

echo "╔════════════════════════════════════════════════════════╗"
echo "║   🚀 ONE-CLICK BACKEND FIX - No API Key Required      ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"

# Step 1: Kill old backend
echo "1️⃣  Stopping old backend process..."
lsof -ti:8080 | xargs kill -9 2>/dev/null
sleep 1
echo "   ✅ Old backend stopped"
echo ""

# Step 2: Verify files
echo "2️⃣  Verifying new JavaScript processor files..."
if [ -f "backend/src/services/noAiProcessor.js" ] && [ -f "backend/src/services/dashboard/jsGenerator.js" ]; then
    echo "   ✅ JavaScript processor files found"
else
    echo "   ❌ Missing processor files!"
    exit 1
fi
echo ""

# Step 3: Update frontend .env
echo "3️⃣  Configuring frontend..."
echo "VITE_API_URL=http://localhost:8080" > .env
echo "   ✅ Frontend configured for port 8080"
echo ""

# Step 4: Start backend
echo "4️⃣  Starting backend with new code..."
cd backend
PORT=8080 node src/server.js > ../backend.log 2>&1 &
BACKEND_PID=$!
cd ..

# Wait for backend
sleep 3

# Step 5: Test backend
echo "5️⃣  Testing backend..."
HEALTH_CHECK=$(curl -s http://localhost:8080/health 2>&1)

if echo "$HEALTH_CHECK" | grep -q "healthy"; then
    echo "   ✅ Backend is healthy!"
    echo ""
    
    # Test file upload
    echo "6️⃣  Testing file upload with JavaScript processor..."
    UPLOAD_TEST=$(curl -s -X POST http://localhost:8080/api/upload \
      -F "file=@sample-data.csv" 2>&1)
    
    if echo "$UPLOAD_TEST" | grep -q '"success":true'; then
        echo "   ✅ File upload works WITHOUT API key!"
        echo ""
        echo "╔════════════════════════════════════════════════════════╗"
        echo "║              ✅ BACKEND IS READY!                      ║"
        echo "╚════════════════════════════════════════════════════════╝"
        echo ""
        echo "📊 Backend Info:"
        echo "   • URL: http://localhost:8080"
        echo "   • PID: $BACKEND_PID"
        echo "   • Log: backend.log"
        echo "   • Status: Running with JavaScript processor"
        echo ""
        echo "🎯 Next Steps:"
        echo "   1. Open: http://localhost:3003/"
        echo "   2. Click: Generate Dashboard"
        echo "   3. Upload: Your XLSX file"
        echo "   4. ✅ Success! (No API key needed)"
        echo ""
        echo "🛑 To stop backend: kill $BACKEND_PID"
        echo ""
        echo "💡 Logs are in: backend.log"
        echo "   View logs: tail -f backend.log"
        echo ""
    else
        echo "   ⚠️  Upload test returned:"
        echo "$UPLOAD_TEST" | head -5
        echo ""
        echo "Backend is running but upload may have issues."
        echo "Check logs: tail -f backend.log"
        echo "Backend PID: $BACKEND_PID"
    fi
else
    echo "   ❌ Backend health check failed!"
    echo "   Response: $HEALTH_CHECK"
    echo ""
    echo "Checking logs..."
    cat backend.log 2>/dev/null | tail -20
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

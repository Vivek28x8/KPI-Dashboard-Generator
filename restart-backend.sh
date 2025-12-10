#!/bin/bash

echo "🔄 Restarting Backend with New Code"
echo "===================================="
echo ""

# Kill existing backend process on port 8080
echo "1️⃣ Stopping existing backend..."
lsof -ti:8080 | xargs kill -9 2>/dev/null
sleep 2

# Navigate to backend directory
cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2/backend"

# Check if new files exist
if [ ! -f "src/services/noAiProcessor.js" ]; then
    echo "❌ Error: noAiProcessor.js not found!"
    exit 1
fi

if [ ! -f "src/services/dashboard/jsGenerator.js" ]; then
    echo "❌ Error: jsGenerator.js not found!"
    exit 1
fi

echo "✅ New JavaScript processor files found"
echo ""

# Start backend
echo "2️⃣ Starting backend on port 8080..."
echo ""
PORT=8080 node src/server.js &
BACKEND_PID=$!

# Wait for backend to start
echo "⏳ Waiting for backend to start..."
sleep 3

# Test if backend is running
if curl -s http://localhost:8080/health > /dev/null 2>&1; then
    echo ""
    echo "✅ Backend is running! (PID: $BACKEND_PID)"
    echo ""
    echo "📊 Testing file upload..."
    echo ""
    
    # Test with sample CSV
    RESPONSE=$(curl -s -X POST http://localhost:8080/api/upload \
      -F "file=@../sample-data.csv")
    
    if echo "$RESPONSE" | grep -q '"success":true'; then
        echo "✅ File upload works!"
        echo ""
        echo "Dashboard generated:"
        echo "$RESPONSE" | jq '.dashboard.summary' 2>/dev/null || echo "(Full response logged)"
    else
        echo "⚠️  Upload response:"
        echo "$RESPONSE"
    fi
    
    echo ""
    echo "============================================"
    echo "✅ Backend is ready on http://localhost:8080"
    echo "============================================"
    echo ""
    echo "Backend PID: $BACKEND_PID"
    echo "To stop: kill $BACKEND_PID"
    echo ""
    echo "Now open: http://localhost:3003/"
    echo "And upload your XLSX file!"
    echo ""
else
    echo "❌ Backend failed to start"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

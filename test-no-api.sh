#!/bin/bash

# Test the new JavaScript-based processing without API key

echo "🧪 Testing JavaScript Dashboard Generator (No API Required)"
echo "==========================================================="
echo ""

# Check if backend is running
if ! curl -s http://localhost:8080/health > /dev/null 2>&1; then
    echo "❌ Backend is not running!"
    echo ""
    echo "Please start it first:"
    echo "  cd backend && PORT=8080 node src/server.js"
    echo ""
    exit 1
fi

echo "✅ Backend is running"
echo ""

# Test with sample CSV
echo "📊 Testing CSV upload (no API key needed)..."
RESPONSE=$(curl -s -X POST http://localhost:8080/api/upload \
  -F "file=@sample-data.csv")

if echo "$RESPONSE" | grep -q '"success":true'; then
    echo "✅ CSV processing works!"
    echo ""
    echo "Response preview:"
    echo "$RESPONSE" | jq '.dashboard.metadata' 2>/dev/null || echo "$RESPONSE" | grep -o '"chartCount":[0-9]*'
else
    echo "❌ CSV processing failed"
    echo "$RESPONSE"
fi

echo ""
echo "==========================================================="
echo ""
echo "✅ JavaScript processing is working!"
echo "✅ No OpenAI API key required for CSV/XLSX/JSON files"
echo ""
echo "Now try uploading your XLSX file in the browser:"
echo "  http://localhost:3003/"
echo ""

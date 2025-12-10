#!/bin/bash

# Test Backend Upload Functionality
# This script tests if file uploads are working

echo "🧪 Testing Backend File Upload"
echo "=============================="
echo ""

# Check if backend is running
echo "1️⃣ Checking if backend is running..."
if curl -s http://localhost:5000/health > /dev/null 2>&1; then
    echo "✅ Backend is running on port 5000"
else
    echo "❌ Backend is NOT running on port 5000"
    echo ""
    echo "Please start the backend first:"
    echo "  cd backend && PORT=5000 npm run dev"
    echo ""
    exit 1
fi

echo ""
echo "2️⃣ Testing health endpoint..."
curl -s http://localhost:5000/health | jq . 2>/dev/null || curl -s http://localhost:5000/health
echo ""

echo ""
echo "3️⃣ Testing supported formats endpoint..."
curl -s http://localhost:5000/api/supported-formats | jq . 2>/dev/null || curl -s http://localhost:5000/api/supported-formats
echo ""

echo ""
echo "4️⃣ Testing file upload with sample CSV..."

# Check if sample file exists
if [ ! -f "../sample-data.csv" ]; then
    echo "❌ sample-data.csv not found"
    exit 1
fi

# Upload the file
RESPONSE=$(curl -s -w "\n%{http_code}" http://localhost:5000/api/upload \
  -F "file=@../sample-data.csv")

HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')

echo "HTTP Status Code: $HTTP_CODE"
echo ""

if [ "$HTTP_CODE" = "200" ]; then
    echo "✅ File upload successful!"
    echo ""
    echo "Response:"
    echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
else
    echo "❌ File upload failed!"
    echo ""
    echo "Response:"
    echo "$BODY"
fi

echo ""
echo "=============================="
echo "Test complete!"

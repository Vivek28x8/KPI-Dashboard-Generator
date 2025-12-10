#!/bin/bash

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║         🧪 Testing XLSX Fix - Data Accuracy Verification     ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

# Test if backend is running
if ! curl -s http://localhost:8080/health > /dev/null 2>&1; then
    echo "❌ Backend not running! Starting it..."
    cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"
    ./fix-backend.sh
    sleep 3
fi

cd "/Users/mac-obs-54/Downloads/AI KPI Dashboard 2"

echo "1️⃣  Testing CSV Upload (baseline test)..."
echo ""

RESPONSE=$(curl -s -X POST http://localhost:8080/api/upload \
  -F "file=@sample-data.csv")

if echo "$RESPONSE" | grep -q '"success":true'; then
    echo "✅ CSV Upload works"
    ROWS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.rowCount // 0')
    COLS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.columnCount // 0')
    KPIS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.kpiCount // 0')
    CHARTS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.chartCount // 0')
    
    echo "   • Rows: $ROWS"
    echo "   • Columns: $COLS"
    echo "   • KPIs: $KPIS"
    echo "   • Charts: $CHARTS"
else
    echo "❌ CSV upload failed"
    echo "$RESPONSE" | jq .
fi

echo ""
echo "2️⃣  Testing XLSX Upload (your actual file)..."
echo ""

if [ -f "dashboard_kpi_2026.xlsx" ]; then
    echo "Found dashboard_kpi_2026.xlsx, uploading..."
    
    RESPONSE=$(curl -s -X POST http://localhost:8080/api/upload \
      -F "file=@dashboard_kpi_2026.xlsx")
    
    if echo "$RESPONSE" | grep -q '"success":true'; then
        echo "✅ XLSX Upload works"
        ROWS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.rowCount // 0')
        COLS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.columnCount // 0')
        KPIS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.kpiCount // 0')
        CHARTS=$(echo "$RESPONSE" | jq -r '.dashboard.metadata.chartCount // 0')
        
        echo "   • Rows: $ROWS"
        echo "   • Columns: $COLS"
        echo "   • KPIs: $KPIS"
        echo "   • Charts: $CHARTS"
        echo ""
        echo "   KPI Cards:"
        echo "$RESPONSE" | jq -r '.dashboard.kpiCards[]? | "     - \(.title): \(.value) (format: \(.format))"'
        echo ""
        echo "   Charts:"
        echo "$RESPONSE" | jq -r '.dashboard.charts[]? | "     - \(.type): \(.title)"'
    else
        echo "❌ XLSX upload failed"
        echo "$RESPONSE" | jq .
    fi
else
    echo "⚠️  dashboard_kpi_2026.xlsx not found"
    echo "   Place your XLSX file in the project root and run again"
fi

echo ""
echo "3️⃣  Check Backend Logs for Details"
echo ""
echo "Recent processing logs:"
tail -20 backend.log | grep -E "Processing file|XLSX Processing|Analyzing|KPI|Generated"

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "✅ Testing Complete!"
echo ""
echo "To see full logs: tail -f backend.log"
echo "To upload in browser: http://localhost:3003/"
echo "════════════════════════════════════════════════════════════════"

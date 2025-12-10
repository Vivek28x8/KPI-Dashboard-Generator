#!/bin/bash

# Backend Runner - Start backend with proper configuration
# This script provides instructions since automated start is blocked by macOS

clear
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 AI KPI Dashboard - Backend Server"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "⚠️  macOS Security Note:"
echo "Due to macOS security, you must run this in a terminal."
echo ""
echo "This script will start the backend server for you!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if we're in the right directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR/backend" || {
    echo "❌ Error: Cannot find backend directory"
    exit 1
}

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install --silent || {
        echo "❌ Failed to install dependencies"
        exit 1
    }
    echo "✅ Dependencies installed"
    echo ""
fi

# Check for .env
if [ ! -f ".env" ]; then
    echo "⚙️  Creating .env file..."
    cp .env.example .env
    echo "✅ .env file created"
    echo ""
fi

# Check OpenAI API key
if grep -q "your_openai_api_key_here" .env 2>/dev/null; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "⚠️  OpenAI API Key Required"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "To process uploaded files, you need an OpenAI API key."
    echo ""
    echo "1. Get your key: https://platform.openai.com/api-keys"
    echo "2. Edit: backend/.env"
    echo "3. Add: OPENAI_API_KEY=sk-YOUR-KEY-HERE"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -p "Press Enter to continue anyway (or Ctrl+C to exit)..."
fi

# Update frontend .env
cd "$SCRIPT_DIR"
echo "VITE_API_URL=http://localhost:8080" > .env
echo "✅ Frontend configured to use port 8080"
echo ""

cd "$SCRIPT_DIR/backend"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 Starting Backend Server"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📡 Backend URL:  http://localhost:8080"
echo "🌐 Frontend URL: http://localhost:3003 (or 3004)"
echo ""
echo "✅ Ready to process file uploads!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "⚡ Keep this terminal open while using the app"
echo "⚡ Press Ctrl+C to stop the server"
echo ""
echo "Starting in 3 seconds..."
sleep 1 && echo "2..." && sleep 1 && echo "1..." && sleep 1
echo ""

# Start the backend
PORT=8080 node src/server.js

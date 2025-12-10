#!/bin/bash

# AI KPI Dashboard - Backend Starter with Port Detection
# This script automatically finds an available port and starts the backend

echo "🚀 AI KPI Dashboard - Starting Backend Server"
echo "=============================================="
echo ""

# Navigate to backend directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR/backend" || exit 1

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies (this may take a minute)..."
    npm install --silent
    echo "✅ Dependencies installed"
    echo ""
fi

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "⚙️  Creating .env file..."
    cp .env.example .env
    echo "✅ .env file created"
    echo ""
fi

# Check for OpenAI API key
if grep -q "your_openai_api_key_here" .env 2>/dev/null; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "⚠️  IMPORTANT: OpenAI API Key Required!"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "File uploads require an OpenAI API key to work."
    echo ""
    echo "Please add your API key to: backend/.env"
    echo "  OPENAI_API_KEY=sk-YOUR-KEY-HERE"
    echo ""
    echo "Get your key from: https://platform.openai.com/api-keys"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Function to check if port is available
check_port() {
    lsof -ti:$1 > /dev/null 2>&1
    return $?
}

# Try to find an available port
PORT=5000
MAX_PORT=5010

echo "🔍 Finding available port..."

while [ $PORT -le $MAX_PORT ]; do
    if ! check_port $PORT; then
        echo "✅ Port $PORT is available"
        break
    fi
    echo "⚠️  Port $PORT is in use, trying next..."
    PORT=$((PORT + 1))
done

if [ $PORT -gt $MAX_PORT ]; then
    echo "❌ No available ports found between 5000-$MAX_PORT"
    echo ""
    echo "Please close some applications and try again."
    exit 1
fi

# Update .env with the selected port
sed -i.bak "s/^PORT=.*/PORT=$PORT/" .env 2>/dev/null || echo "PORT=$PORT" >> .env

# Update frontend .env
FRONTEND_ENV="../.env"
if [ -f "$FRONTEND_ENV" ]; then
    echo "📝 Updating frontend configuration..."
    echo "VITE_API_URL=http://localhost:$PORT" > "$FRONTEND_ENV"
    echo "✅ Frontend configured to use port $PORT"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 Backend Starting Successfully!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📡 Backend URL:  http://localhost:$PORT"
echo "🌐 Frontend URL: http://localhost:3003 (or 3004)"
echo ""
echo "✅ Ready to accept file uploads!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Keep this terminal window open while using the app."
echo "Press Ctrl+C to stop the server."
echo ""
echo "Starting server..."
echo ""

# Start the backend
PORT=$PORT npm run dev

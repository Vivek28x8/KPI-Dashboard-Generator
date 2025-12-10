#!/bin/bash

# AI KPI Dashboard - Backend Starter Script
# This script helps you start the backend server

echo "🚀 AI KPI Dashboard - Backend Setup"
echo "===================================="
echo ""

# Navigate to backend directory
cd "$(dirname "$0")/backend" || exit 1

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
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
if grep -q "your_openai_api_key_here" .env; then
    echo "⚠️  WARNING: OpenAI API key not configured!"
    echo ""
    echo "Please edit backend/.env and add your OpenAI API key:"
    echo "  OPENAI_API_KEY=sk-YOUR-KEY-HERE"
    echo ""
    echo "Get your API key from: https://platform.openai.com/api-keys"
    echo ""
    read -p "Have you added your API key? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ Please add your API key and run this script again."
        exit 1
    fi
fi

# Start the backend
echo "🚀 Starting backend server on port 5001..."
echo ""
echo "Backend will be available at: http://localhost:5001"
echo "Press Ctrl+C to stop the server"
echo ""

PORT=5001 npm run dev

#!/bin/bash

# 🚀 Gemini AI Integration - Quick Setup Script
# This script sets up Google Gemini AI for the Refine button

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  🤖 Gemini AI Integration Setup"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Step 1: Install package
echo "📦 Step 1/4: Installing Google Generative AI package..."
cd backend
npm install @google/generative-ai
if [ $? -ne 0 ]; then
    echo "❌ Failed to install package"
    exit 1
fi
echo "✅ Package installed successfully"
echo ""

# Step 2: Check for .env file
echo "🔧 Step 2/4: Checking environment configuration..."
if [ ! -f .env ]; then
    echo "⚠️  .env file not found. Creating from template..."
    
    cat > .env << 'EOF'
# Server Configuration
PORT=5000
NODE_ENV=development
HOST=127.0.0.1

# Google Gemini API Key (Primary)
GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM
DEFAULT_AI_PROVIDER=gemini

# OpenAI API Key (Optional - Fallback)
OPENAI_API_KEY=your_openai_api_key_here
OPENAI_MODEL=gpt-4o-mini

# Frontend URL (for CORS)
FRONTEND_URL=http://localhost:5173
EOF
    
    echo "✅ .env file created with Gemini API key"
else
    # Check if GEMINI_API_KEY exists
    if grep -q "GEMINI_API_KEY" .env; then
        echo "✅ GEMINI_API_KEY already exists in .env"
    else
        echo "⚠️  Adding GEMINI_API_KEY to .env..."
        echo "" >> .env
        echo "# Google Gemini API Key" >> .env
        echo "GEMINI_API_KEY=AIzaSyBown3f7SfURlHdfaBvO_YI6sWdLHKMqBM" >> .env
        echo "DEFAULT_AI_PROVIDER=gemini" >> .env
        echo "✅ GEMINI_API_KEY added to .env"
    fi
fi
echo ""

# Step 3: Verify files
echo "🔍 Step 3/4: Verifying integration files..."
FILES=(
    "src/services/analysis/refineGemini.js"
    "src/controllers/refineController.js"
    "src/routes/refineRoute.js"
)

all_exist=true
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file (MISSING)"
        all_exist=false
    fi
done

if [ "$all_exist" = false ]; then
    echo ""
    echo "⚠️  Some files are missing. Please ensure all integration files are present."
    exit 1
fi
echo ""

# Step 4: Test API key
echo "🧪 Step 4/4: Testing Gemini API connection..."
node -e "
const { GoogleGenerativeAI } = require('@google/generative-ai');
require('dotenv').config();

const apiKey = process.env.GEMINI_API_KEY;

if (!apiKey || apiKey === 'your_gemini_api_key_here') {
    console.log('❌ Invalid or missing API key in .env file');
    process.exit(1);
}

const genAI = new GoogleGenerativeAI(apiKey);
const model = genAI.getGenerativeModel({ model: 'gemini-pro' });

(async () => {
    try {
        const result = await model.generateContent('Hello');
        const response = await result.response;
        const text = response.text();
        
        if (text) {
            console.log('✅ Gemini API connection successful!');
            console.log('   Response preview: ' + text.substring(0, 50) + '...');
        }
    } catch (error) {
        console.log('❌ API connection failed: ' + error.message);
        process.exit(1);
    }
})();
" 2>/dev/null

if [ $? -eq 0 ]; then
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  ✅ Setup Complete!"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "🚀 Next steps:"
    echo "   1. Start backend:  npm run dev"
    echo "   2. Start frontend: cd .. && npm run dev"
    echo "   3. Click 'Refine' button to test!"
    echo ""
    echo "📖 Full documentation: GEMINI_INTEGRATION_GUIDE.md"
    echo ""
else
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  ⚠️  Setup Complete (with warnings)"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "⚠️  API test failed, but setup is complete."
    echo "   This might be due to:"
    echo "   - Rate limiting"
    echo "   - Network issues"
    echo "   - Invalid API key"
    echo ""
    echo "🔧 Please verify your API key and try:"
    echo "   npm run dev"
    echo ""
fi

#!/bin/bash

# Botswana Trade Platform - Railway Deployment Script
echo "🚀 Deploying Botswana Trade Platform Backend to Railway..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📁 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial backend commit for Railway deployment"
    echo "✅ Git repository initialized"
else
    echo "📁 Git repository already exists"
fi

# Check if remote origin is set
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "🔗 Please set your GitHub remote origin:"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git"
    echo ""
    echo "   Then run: git push -u origin main"
else
    echo "🔗 Remote origin is already set"
    echo "📤 Pushing to GitHub..."
    git add .
    git commit -m "Update backend for Railway deployment"
    git push origin main
    echo "✅ Code pushed to GitHub"
fi

echo ""
echo "🎯 Next Steps:"
echo "1. Go to [railway.app](https://railway.app)"
echo "2. Click 'New Project'"
echo "3. Select 'Deploy from GitHub repo'"
echo "4. Choose your backend repository"
echo "5. Add environment variables:"
echo "   - DATABASE_URL: Your Neon database URL"
echo "   - SESSION_SECRET: A random secret string"
echo "   - NODE_ENV: production"
echo ""
echo "🚀 Railway will automatically build and deploy your backend!"
echo "📊 Monitor deployment at: https://railway.app/dashboard"

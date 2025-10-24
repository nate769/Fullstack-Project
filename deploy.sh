#!/bin/bash
# Quick deployment script for Movie App

echo "🚀 Movie App Deployment Script"
echo "================================"

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Git repository not initialized. Please run:"
    echo "   git init"
    echo "   git add ."
    echo "   git commit -m 'Initial commit'"
    echo "   git remote add origin <your-github-repo-url>"
    echo "   git push -u origin master"
    exit 1
fi

# Check if there are uncommitted changes
if [ -n "$(git status --porcelain)" ]; then
    echo "📝 Uncommitted changes detected. Committing them..."
    git add .
    git commit -m "Prepare for deployment - $(date)"
fi

# Push to GitHub
echo "📤 Pushing to GitHub..."
git push origin master

echo "✅ Code pushed to GitHub successfully!"
echo ""
echo "🎯 Next Steps:"
echo "1. Go to Railway.app and deploy your backend"
echo "2. Go to Vercel.com and deploy your frontend"
echo "3. Update environment variables as described in DEPLOYMENT.md"
echo ""
echo "📖 For detailed instructions, see DEPLOYMENT.md"

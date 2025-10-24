@echo off
echo 🚀 Movie App Deployment Script
echo ================================

REM Check if git is initialized
if not exist ".git" (
    echo ❌ Git repository not initialized. Please run:
    echo    git init
    echo    git add .
    echo    git commit -m "Initial commit"
    echo    git remote add origin ^<your-github-repo-url^>
    echo    git push -u origin master
    pause
    exit /b 1
)

REM Check if there are uncommitted changes
git status --porcelain > temp_status.txt
if not %errorlevel%==0 (
    echo 📝 Uncommitted changes detected. Committing them...
    git add .
    git commit -m "Prepare for deployment - %date% %time%"
)

REM Push to GitHub
echo 📤 Pushing to GitHub...
git push origin master

echo ✅ Code pushed to GitHub successfully!
echo.
echo 🎯 Next Steps:
echo 1. Go to Railway.app and deploy your backend
echo 2. Go to Vercel.com and deploy your frontend
echo 3. Update environment variables as described in DEPLOYMENT.md
echo.
echo 📖 For detailed instructions, see DEPLOYMENT.md
pause

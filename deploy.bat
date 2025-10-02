@echo off
echo ========================================
echo    BOOKSTORE FRONTEND DEPLOYMENT
echo ========================================
echo.

echo [1/6] Checking Git status...
git status

echo.
echo [2/6] Adding all files to Git...
git add .

echo.
echo [3/6] Committing changes...
set /p commit_message="Enter commit message (or press Enter for default): "
if "%commit_message%"=="" set commit_message="Update frontend for GitHub Pages deployment"
git commit -m "%commit_message%"

echo.
echo [4/6] Current remotes:
git remote -v

echo.
echo ========================================
echo   NEXT STEPS - Manual Actions Required
echo ========================================
echo.
echo 1. CREATE NEW GITHUB REPOSITORY:
echo    - Go to: https://github.com/new
echo    - Repository name: bookstore-frontend
echo    - Make it PUBLIC (for GitHub Pages)
echo    - DO NOT initialize with README
echo.
echo 2. ADD REMOTE AND PUSH:
echo    git remote add origin https://github.com/YOUR_USERNAME/bookstore-frontend.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. ENABLE GITHUB PAGES:
echo    - Go to repository Settings → Pages
echo    - Source: Deploy from a branch
echo    - Branch: main / (root)
echo    - Save
echo.
echo 4. UPDATE BACKEND URL:
echo    - Deploy your backend to Heroku/Railway/Vercel
echo    - Update config.js with new backend URL
echo    - Commit and push changes
echo.
echo 5. ACCESS YOUR SITE:
echo    - URL: https://YOUR_USERNAME.github.io/bookstore-frontend
echo    - Wait 2-5 minutes for deployment
echo.
echo ========================================

pause
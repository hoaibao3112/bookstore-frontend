# Bookstore Frontend Deployment Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    BOOKSTORE FRONTEND DEPLOYMENT" -ForegroundColor Cyan  
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/6] Checking Git status..." -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "[2/6] Adding all files to Git..." -ForegroundColor Yellow
git add .

Write-Host ""
Write-Host "[3/6] Committing changes..." -ForegroundColor Yellow
$commitMessage = Read-Host "Enter commit message (or press Enter for default)"
if ([string]::IsNullOrEmpty($commitMessage)) {
    $commitMessage = "Update frontend for GitHub Pages deployment"
}
git commit -m $commitMessage

Write-Host ""
Write-Host "[4/6] Current remotes:" -ForegroundColor Yellow
git remote -v

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "   NEXT STEPS - Manual Actions Required" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "1. CREATE NEW GITHUB REPOSITORY:" -ForegroundColor White
Write-Host "   - Go to: https://github.com/new" -ForegroundColor Gray
Write-Host "   - Repository name: bookstore-frontend" -ForegroundColor Gray
Write-Host "   - Make it PUBLIC (for GitHub Pages)" -ForegroundColor Gray
Write-Host "   - DO NOT initialize with README" -ForegroundColor Gray
Write-Host ""

Write-Host "2. ADD REMOTE AND PUSH:" -ForegroundColor White
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/bookstore-frontend.git" -ForegroundColor Gray
Write-Host "   git branch -M main" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""

Write-Host "3. ENABLE GITHUB PAGES:" -ForegroundColor White
Write-Host "   - Go to repository Settings → Pages" -ForegroundColor Gray
Write-Host "   - Source: Deploy from a branch" -ForegroundColor Gray
Write-Host "   - Branch: main / (root)" -ForegroundColor Gray
Write-Host "   - Save" -ForegroundColor Gray
Write-Host ""

Write-Host "4. UPDATE BACKEND URL:" -ForegroundColor White
Write-Host "   - Deploy your backend to Heroku/Railway/Vercel" -ForegroundColor Gray
Write-Host "   - Update config.js with new backend URL" -ForegroundColor Gray
Write-Host "   - Commit and push changes" -ForegroundColor Gray
Write-Host ""

Write-Host "5. ACCESS YOUR SITE:" -ForegroundColor White
Write-Host "   - URL: https://YOUR_USERNAME.github.io/bookstore-frontend" -ForegroundColor Gray
Write-Host "   - Wait 2-5 minutes for deployment" -ForegroundColor Gray
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan

Read-Host "Press Enter to continue"
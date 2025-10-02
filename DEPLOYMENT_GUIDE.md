# 🚀 QUICK DEPLOYMENT GUIDE

## Step 1: Prepare Repository
```bash
# Navigate to frontend-deploy folder
cd C:\Users\PC\Desktop\WebBanSach\frontend-deploy

# Run deployment script
./deploy.bat
# OR
./deploy.ps1
```

## Step 2: Create GitHub Repository
1. Go to: https://github.com/new
2. Repository name: `bookstore-frontend`
3. Make it **PUBLIC** (required for free GitHub Pages)
4. **DO NOT** initialize with README/gitignore

## Step 3: Push to GitHub
```bash
# Add remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/bookstore-frontend.git

# Push code
git branch -M main
git push -u origin main
```

## Step 4: Enable GitHub Pages  
1. Go to repository **Settings** → **Pages**
2. **Source**: Deploy from a branch
3. **Branch**: main / (root)
4. **Save**

## Step 5: Update Config (After Backend Deployment)
```javascript
// In config.js, update production URL:
production: {
  API_BASE_URL: 'https://your-backend-app.herokuapp.com/api',
  IS_PRODUCTION: true
}
```

## Step 6: Access Your Site
- **URL**: https://YOUR_USERNAME.github.io/bookstore-frontend
- **Wait**: 2-5 minutes for first deployment

## 🔧 Backend Deployment Options:
- **Heroku**: https://heroku.com
- **Railway**: https://railway.app  
- **Vercel**: https://vercel.com
- **Render**: https://render.com

---
✅ **Your frontend is now ready for GitHub Pages!**
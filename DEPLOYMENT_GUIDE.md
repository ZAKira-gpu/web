# 🚀 Vercel Deployment Guide

## Prerequisites
- [Vercel Account](https://vercel.com/signup)
- [Git](https://git-scm.com/) installed
- [Flutter](https://flutter.dev/docs/get-started/install) installed

## Step 1: Build Your Flutter Web App

### Option A: Use the Optimized Build Script
```bash
# Windows PowerShell
.\build_web_optimized.ps1
```

### Option B: Manual Build
```bash
# Clean previous builds
flutter clean

# Get dependencies
flutter pub get

# Build optimized web version
flutter build web --release --web-renderer canvaskit --dart-define=FLUTTER_WEB_USE_SKIA=true --optimization-level=4 --tree-shake-icons
```

## Step 2: Deploy to Vercel

### Method 1: Vercel CLI (Recommended)

1. **Install Vercel CLI**
   ```bash
   npm install -g vercel
   ```

2. **Login to Vercel**
   ```bash
   vercel login
   ```

3. **Deploy**
   ```bash
   # Navigate to your project directory
   cd your-portfolio-directory
   
   # Deploy to Vercel
   vercel --prod
   ```

4. **Follow the prompts:**
   - Set up and deploy: `Y`
   - Which scope: Select your account
   - Link to existing project: `N`
   - Project name: `your-portfolio-name`
   - Directory: `build/web`
   - Override settings: `N`

### Method 2: GitHub Integration (Automatic)

1. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Add Vercel deployment configuration"
   git push origin main
   ```

2. **Connect to Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository
   - Set build settings:
     - Framework Preset: `Other`
     - Build Command: `flutter build web --release --web-renderer canvaskit --optimization-level=4`
     - Output Directory: `build/web`
     - Install Command: `flutter pub get`

3. **Deploy**
   - Click "Deploy"
   - Vercel will automatically build and deploy your app

### Method 3: Drag & Drop

1. **Build your app** (use the build script above)
2. **Go to [vercel.com](https://vercel.com)**
3. **Create new project**
4. **Drag and drop** the `build/web` folder
5. **Deploy**

## Step 3: Configure Custom Domain (Optional)

1. **Go to your Vercel dashboard**
2. **Select your project**
3. **Go to Settings → Domains**
4. **Add your custom domain**
5. **Update DNS records** as instructed

## Step 4: Environment Variables (If Needed)

If your app uses environment variables:

1. **Go to Vercel dashboard**
2. **Select your project**
3. **Go to Settings → Environment Variables**
4. **Add your variables**

## Step 5: Verify Deployment

### Check Performance
- **Lighthouse Score**: Should be 90+ on all metrics
- **Mobile Performance**: Test on actual mobile devices
- **Load Speed**: Should be under 3 seconds on 3G

### Test Features
- ✅ Navigation works
- ✅ Animations are smooth
- ✅ Mobile responsiveness
- ✅ All links work
- ✅ Images load properly

## Troubleshooting

### Build Issues
```bash
# If build fails, try:
flutter clean
flutter pub get
flutter build web --release
```

### Deployment Issues
- **Check build output**: Ensure `build/web` folder exists
- **Verify vercel.json**: Ensure it's in the root directory
- **Check file paths**: Ensure all assets are in the correct location

### Performance Issues
- **Optimize images**: Convert to WebP format
- **Reduce bundle size**: Use tree-shaking
- **Enable compression**: Vercel handles this automatically

## Performance Monitoring

### Vercel Analytics
1. **Enable Vercel Analytics** in your project settings
2. **Monitor Core Web Vitals**
3. **Track user experience metrics**

### Custom Monitoring
```javascript
// Add to your index.html for custom analytics
<script>
  // Track page loads
  window.addEventListener('load', function() {
    console.log('Portfolio loaded successfully');
  });
</script>
```

## Post-Deployment Checklist

- [ ] Website loads correctly
- [ ] All animations work smoothly
- [ ] Mobile performance is good
- [ ] All links are functional
- [ ] Images load properly
- [ ] SEO meta tags are present
- [ ] Social media previews work
- [ ] Analytics are tracking
- [ ] Custom domain is configured (if applicable)

## Continuous Deployment

### Automatic Deployments
- **GitHub Integration**: Every push to main branch
- **Preview Deployments**: Every pull request
- **Production Deployments**: Merged pull requests

### Manual Deployments
```bash
# Redeploy manually
vercel --prod
```

## Support

If you encounter issues:
1. **Check Vercel logs** in the dashboard
2. **Verify build output** locally
3. **Test on different browsers**
4. **Check mobile performance**

---

**Your optimized Flutter portfolio is now live on Vercel! 🎉** 